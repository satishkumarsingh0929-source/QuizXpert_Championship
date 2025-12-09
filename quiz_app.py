
import sqlite3
import random
import time
from typing import List, Dict, Any, Tuple

DATABASE_FILE = 'quiz_championship.db'

class QuizManager:
    """Manages the quiz flow, database interaction, and scoring logic."""

    def __init__(self, db_path: str = DATABASE_FILE):
        """Initializes the database connection."""
        self.db_path = db_path
        self.conn = self._get_db_connection()
        self.cursor = self.conn.cursor()
        print(f"QuizManager initialized, connecting to {db_path}")

    def _get_db_connection(self):
        """Creates and returns a database connection object."""
        try:
            conn = sqlite3.connect(self.db_path)
            conn.row_factory = sqlite3.Row # Allows accessing columns by name
            return conn
        except sqlite3.Error as e:
            print(f"Database connection error: {e}")
            return None

    def initialize_database(self):
        """
        Runs the SQL schema to set up the tables.
        In a real app, this would be run once during setup.
        """
        try:
            with open('database_schema.sql', 'r') as f:
                sql_script = f.read()
            self.cursor.executescript(sql_script)
            self.conn.commit()
            print("Database schema and sample data initialized successfully.")
        except Exception as e:
            print(f"Error initializing database: {e}")

    # --- User Authentication & Session Management ---
    def register_or_login_user(self, name: str) -> int:
        """Finds user by name or creates a new one, returning the user_id."""
        self.cursor.execute("SELECT user_id FROM users WHERE name = ?", (name,))
        user = self.cursor.fetchone()
        if user:
            return user['user_id']
        
        # User does not exist, create new user
        self.cursor.execute("INSERT INTO users (name) VALUES (?)", (name,))
        self.conn.commit()
        return self.cursor.lastrowid

    # --- Quiz Management ---
    def fetch_questions(self, round_num: int, limit: int) -> List[Dict[str, Any]]:
        """Fetches questions for the specified round."""
        difficulty = 'medium' if round_num == 1 else 'hard'
        
        # Select random questions for the round
        self.cursor.execute("""
            SELECT question_id, text, option_a, option_b, option_c, option_d, correct_option 
            FROM questions 
            WHERE round = ? AND difficulty = ? 
            ORDER BY RANDOM() LIMIT ?
        """, (round_num, difficulty, limit))
        
        questions = [dict(row) for row in self.cursor.fetchall()]
        
        # For the frontend, remove the correct_option before sending
        for q in questions:
            q.pop('correct_option', None)
        
        return questions

    # --- Scoring & Submission ---
    def check_answer(self, question_id: int, selected_option: str) -> bool:
        """Checks if the submitted answer is correct."""
        self.cursor.execute("SELECT correct_option FROM questions WHERE question_id = ?", (question_id,))
        result = self.cursor.fetchone()
        if result:
            return result['correct_option'] == selected_option
        return False

    def record_round_1_score(self, user_id: int, correct_count: int, total_time: float):
        """Records the score for Round 1, used for qualification."""
        
        # Qualification Logic: Based on accuracy (correct_count) and speed (lower total_time)
        # For simplicity, we'll auto-qualify if they score 8 or more.
        qualification_status = correct_count >= 8
        
        self.cursor.execute("""
            INSERT INTO scores (user_id, round_1_score, round_1_total_time, qualification_status)
            VALUES (?, ?, ?, ?)
            ON CONFLICT(user_id) DO UPDATE SET
                round_1_score = excluded.round_1_score,
                round_1_total_time = excluded.round_1_total_time,
                qualification_status = excluded.qualification_status
        """, (user_id, correct_count, total_time, qualification_status))
        self.conn.commit()

        return qualification_status

    def record_round_2_score(self, user_id: int, correct_count: int):
        """Records the final score for Round 2."""
        self.cursor.execute("""
            UPDATE scores SET round_2_score = ? WHERE user_id = ?
        """, (correct_count, user_id))
        self.conn.commit()

    # --- Qualification Logic ---
    def check_qualification(self, user_id: int) -> bool:
        """Checks if a user qualified for Round 2 based on Round 1 performance."""
        self.cursor.execute("SELECT qualification_status FROM scores WHERE user_id = ?", (user_id,))
        result = self.cursor.fetchone()
        return result['qualification_status'] if result else False

    # --- Leaderboard Retrieval ---
    def get_leaderboard(self, round_num: int) -> List[Dict[str, Any]]:
        """Retrieves the leaderboard based on the specified round's criteria."""
        if round_num == 1:
            # Round 1: Sort by correct answers (desc), then speed (asc)
            query = """
                SELECT u.name, s.round_1_score as score, s.round_1_total_time as speed
                FROM scores s
                JOIN users u ON u.user_id = s.user_id
                WHERE s.qualification_status = TRUE
                ORDER BY score DESC, speed ASC
                LIMIT 100 -- Top performers
            """
        else:
            # Round 2: Sort by correct answers (desc)
            query = """
                SELECT u.name, s.round_2_score as score
                FROM scores s
                JOIN users u ON u.user_id = s.user_id
                WHERE s.qualification_status = TRUE
                ORDER BY score DESC
                LIMIT 100 -- Top performers
            """
        
        self.cursor.execute(query)
        return [dict(row) for row in self.cursor.fetchall()]

    # --- Simulated Lifeline Data (Most Probable Answer %) ---
    def get_simulated_user_percentages(self, question_id: int) -> Dict[str, float]:
        """Simulates the percentage of other users who selected each option."""
        
        # In a real app, this would query aggregated data from user attempts.
        # Here, we generate realistic-looking percentages where the correct answer 
        # (retrieved from DB) has the highest but not absolute percentage.
        self.cursor.execute("SELECT correct_option FROM questions WHERE question_id = ?", (question_id,))
        correct_option_letter = self.cursor.fetchone()['correct_option'].upper()
        
        options = ['A', 'B', 'C', 'D']
        percentages = {opt: 0.0 for opt in options}
        total_percentage = 0.0
        
        # Assign high probability to the correct answer
        correct_prob = random.uniform(35.0, 50.0)
        percentages[correct_option_letter] = correct_prob
        total_percentage += correct_prob
        
        # Distribute remaining probability among incorrect answers
        remaining_options = [opt for opt in options if opt != correct_option_letter]
        remaining_percent = 100.0 - total_percentage
        
        # Distribute randomly among the incorrect answers
        random_splits = [random.random() for _ in range(len(remaining_options))]
        sum_splits = sum(random_splits)
        
        for i, opt in enumerate(remaining_options):
            share = random_splits[i] / sum_splits
            percentages[opt] = round(remaining_percent * share, 2)
            
        # Final adjustment to ensure it sums to 100 (due to rounding)
        total_sum = sum(percentages.values())
        if total_sum != 100.0:
            diff = 100.0 - total_sum
            # Adjust one of the smaller shares
            for opt in options:
                if percentages[opt] < 30: # Adjust a non-dominant option
                    percentages[opt] = round(percentages[opt] + diff, 2)
                    break
                    
        return {k: f"{v:.2f}%" for k, v in percentages.items()}


# --- Example Usage (How the Backend Would Run) ---
if __name__ == '__main__':
    # Initialize the manager and database
    manager = QuizManager()
    manager.initialize_database()
    
    # Simulate a user login/registration
    user_name = "Alex Trainer"
    user_id = manager.register_or_login_user(user_name)
    print(f"\nUser '{user_name}' logged in with ID: {user_id}")
    
    # Simulate Round 1 completion (Successful Qualification)
    print("\n--- Simulating Round 1 Score Recording ---")
    simulated_correct_r1 = 9
    simulated_time_r1 = 55.45
    qualified = manager.record_round_1_score(user_id, simulated_correct_r1, simulated_time_r1)
    print(f"R1 Score: {simulated_correct_r1}/10, Time: {simulated_time_r1}s. Qualified for R2: {qualified}")

    # Simulate Round 2 completion
    if qualified:
        print("\n--- Simulating Round 2 Score Recording ---")
        simulated_correct_r2 = 12
        manager.record_round_2_score(user_id, simulated_correct_r2)
        print(f"R2 Final Score: {simulated_correct_r2}/15.")

    # Show Leaderboard
    print("\n--- Round 1 Leaderboard (Qualification Ranking) ---")
    leaderboard_r1 = manager.get_leaderboard(round_num=1)
    print(f"R1 Leaderboard Top 5: {leaderboard_r1[:5]}")
    
    print("\n--- Round 2 Leaderboard (Championship Ranking) ---")
    leaderboard_r2 = manager.get_leaderboard(round_num=2)
    print(f"R2 Leaderboard Top 5: {leaderboard_r2[:5]}")
    
    # Simulate Lifeline Data
    # Fetch a sample question ID (e.g., the first hard question)
    manager.cursor.execute("SELECT question_id FROM questions WHERE round = 2 LIMIT 1")
    q_id = manager.cursor.fetchone()['question_id']
    
    print(f"\n--- Simulated 'Most Probable Answer %' for Q ID {q_id} ---")
    percentages = manager.get_simulated_user_percentages(q_id)
    print(percentages)

    manager.conn.close()