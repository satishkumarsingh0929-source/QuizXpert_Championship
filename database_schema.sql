-- File: database_schema.sql

-- 1. Users Table
-- Stores user information, primarily for identification and leaderboard display.
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Questions Table
-- Stores all quiz questions, categorized by round and difficulty.
CREATE TABLE questions (
    question_id INTEGER PRIMARY KEY AUTOINCREMENT,
    text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option TEXT NOT NULL, -- e.g., 'A', 'B', 'C', or 'D'
    difficulty TEXT NOT NULL,     -- 'medium' for Round 1, 'hard' for Round 2
    round INTEGER NOT NULL        -- 1 or 2
);

-- 3. Scores Table (Leaderboard Data)
-- Tracks performance, especially accuracy and speed in Round 1 for qualification.
CREATE TABLE scores (
    score_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    round_1_score INTEGER DEFAULT 0,    -- Number of correct answers in R1 (max 10)
    round_1_total_time REAL DEFAULT 0.0, -- Total time taken for correct answers in R1 (lower is better)
    round_2_score INTEGER DEFAULT 0,    -- Number of correct answers in R2 (max 15)
    qualification_status BOOLEAN DEFAULT FALSE, -- True if user qualifies for Round 2
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Sample Data for Round 1 (Medium Questions)
INSERT INTO questions (text, option_a, option_b, option_c, option_d, correct_option, difficulty, round) VALUES
('What is the capital of Australia?', 'Sydney', 'Melbourne', 'Canberra', 'Perth', 'C', 'medium', 1),
('ICAO stands for?', 'International Civil Aviation Organization', 'Indian Corporation of Agriculture Organization', 'Institute of Company of Accounts Organization', 'None of the above', 'A', 'medium', 1),
('Which planet is known as the Red Planet?', 'Jupiter', 'Mars', 'Venus', 'Saturn', 'B', 'medium', 1),
('Garampani sanctuary is located at', 'Junagarh, Gujarat', 'Diphu, Assam', 'Kohima, Nagaland', 'Gangtok, Sikkim', 'B', 'medium', 1)
('The chemical symbol for water is?', 'O2', 'H2O', 'CO2', 'NaCl', 'B', 'medium', 1),
('Who wrote "To Kill a Mockingbird"?', 'J.K. Rowling', 'Harper Lee', 'Mark Twain', 'F. Scott Fitzgerald', 'B', 'medium', 1),
('What is the largest ocean on Earth?', 'Atlantic', 'Indian', 'Arctic', 'Pacific', 'D', 'medium', 1),
('How many sides does a hexagon have?', 'Five', 'Six', 'Seven', 'Eight', 'B', 'medium', 1),
('What is the primary gas in the Earth''s atmosphere?', 'Oxygen', 'Hydrogen', 'Nitrogen', 'Argon', 'C', 'medium', 1),
('What currency is used in Japan?', 'Yuan', 'Won', 'Yen', 'Ringgit', 'C', 'medium', 1),
('What instrument measures wind speed?', 'Barometer', 'Anemometer', 'Thermometer', 'Hydrometer', 'B', 'medium', 1),
('For which of the following disciplines is Nobel Prize awarded?', 'Physics and Chemistry', 'Physiology or Medicine', 'Literature, Peace and Economics', 'All of the above', 'D', 'medium', 1),
('Which country is famous for the Eiffel Tower?', 'Italy', 'Spain', 'France', 'Germany', 'C', 'medium', 1);

-- Additional Round 1 (medium) sample questions
INSERT INTO questions (text, option_a, option_b, option_c, option_d, correct_option, difficulty, round) VALUES
('Which organ pumps blood through the body?', 'Liver', 'Heart', 'Kidney', 'Lungs', 'B', 'medium', 1),
('Which language is primarily spoken in Brazil?', 'Spanish', 'Portuguese', 'French', 'English', 'B', 'medium', 1),
('What is H2SO4 commonly known as?', 'Hydrochloric acid', 'Sulfuric acid', 'Nitric acid', 'Acetic acid', 'B', 'medium', 1),
('Who painted the Mona Lisa?', 'Vincent Van Gogh', 'Leonardo da Vinci', 'Pablo Picasso', 'Claude Monet', 'B', 'medium', 1),
('Which metal has the chemical symbol Fe?', 'Copper', 'Iron', 'Lead', 'Zinc', 'B', 'medium', 1),
('What is the freezing point of water in Celsius?', '0', '32', '-1', '100', 'A', 'medium', 1),
('Which animal is known as the King of the Jungle?', 'Tiger', 'Lion', 'Elephant', 'Gorilla', 'B', 'medium', 1),
('Which is the smallest prime number?', '0', '1', '2', '3', 'C', 'medium', 1),
('What is the main ingredient in guacamole?', 'Tomato', 'Onion', 'Avocado', 'Potato', 'C', 'medium', 1),
('Which instrument has keys, pedals and strings?', 'Guitar', 'Piano', 'Violin', 'Saxophone', 'B', 'medium', 1),
('What is the largest desert in the world?', 'Gobi', 'Sahara', 'Arabian', 'Kalahari', 'B', 'medium', 1),
('How many continents are there?', '5', '6', '7', '8', 'C', 'medium', 1),
('What is the chemical symbol for Gold?', 'Go', 'Gd', 'Au', 'Ag', 'C', 'medium', 1),
('Which country hosted the 2016 Summer Olympics?', 'China', 'Brazil', 'UK', 'Greece', 'B', 'medium', 1),
('What is the smallest country in the world?', 'Monaco', 'Vatican City', 'Liechtenstein', 'San Marino', 'B', 'medium', 1),
('Who invented the telephone?', 'Thomas Edison', 'Alexander Graham Bell', 'Nikola Tesla', 'Michael Faraday', 'B', 'medium', 1),
('What does HTML stand for?', 'Hyper Text Markup Language', 'High Tech Modern Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language', 'A', 'medium', 1),
('Which planet is closest to the sun?', 'Venus', 'Mercury', 'Earth', 'Mars', 'B', 'medium', 1),
('What is the speed of light?', '300,000 km/s', '150,000 km/s', '500,000 km/s', '200,000 km/s', 'A', 'medium', 1),
('Who was the first President of the United States?', 'Thomas Jefferson', 'George Washington', 'John Adams', 'James Madison', 'B', 'medium', 1),
('What is the chemical formula for table salt?', 'KCl', 'NaCl', 'CaCl2', 'MgCl2', 'B', 'medium', 1),
('Which ocean is the largest?', 'Atlantic', 'Indian', 'Arctic', 'Pacific', 'D', 'medium', 1),
('What does DNA stand for?', 'Deoxyribonucleic Acid', 'Deoxyribose Nucleic Acid', 'Diribonucleic Acid', 'Deoxyribose Nucleotide Acid', 'A', 'medium', 1),
('How many bones are in the human body?', '186', '206', '226', '246', 'B', 'medium', 1),
('What is the capital of France?', 'Lyon', 'Paris', 'Marseille', 'Nice', 'B', 'medium', 1),
('Which element is necessary for respiration?', 'Nitrogen', 'Oxygen', 'Carbon', 'Hydrogen', 'B', 'medium', 1),
('What is the Great Wall of China made of?', 'Wood', 'Brick', 'Stone and Brick', 'Metal', 'C', 'medium', 1),
('Who wrote "Romeo and Juliet"?', 'Christopher Marlowe', 'William Shakespeare', 'Ben Jonson', 'Thomas Kyd', 'B', 'medium', 1),
('What is the capital of Japan?', 'Osaka', 'Kyoto', 'Tokyo', 'Yokohama', 'C', 'medium', 1),
('How many sides does a triangle have?', '2', '3', '4', '5', 'B', 'medium', 1),
('What is the most spoken language in the world?', 'English', 'Spanish', 'Mandarin', 'Hindi', 'C', 'medium', 1),
('Which country is famous for Swiss cheese?', 'Austria', 'Germany', 'Switzerland', 'Netherlands', 'C', 'medium', 1),
('What is the chemical symbol for Silver?', 'Si', 'S', 'Ag', 'Au', 'C', 'medium', 1),
('Who invented the light bulb?', 'Nikola Tesla', 'Thomas Edison', 'Benjamin Franklin', 'Joseph Swan', 'B', 'medium', 1),
('What is the largest mammal in the world?', 'African Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus', 'B', 'medium', 1),
('Which year did World War II end?', '1943', '1944', '1945', '1946', 'C', 'medium', 1),
('What is the capital of Germany?', 'Munich', 'Berlin', 'Hamburg', 'Frankfurt', 'B', 'medium', 1),
('How many inches are in a foot?', '10', '12', '14', '16', 'B', 'medium', 1),
('What is the longest river in Africa?', 'Zambezi', 'Congo', 'Nile', 'Niger', 'C', 'medium', 1),
('Who painted Starry Night?', 'Pablo Picasso', 'Vincent Van Gogh', 'Claude Monet', 'Salvador Dalí', 'B', 'medium', 1),
('What is the capital of India?', 'Mumbai', 'New Delhi', 'Bangalore', 'Kolkata', 'B', 'medium', 1),
('Which gas makes up most of Earth''s atmosphere?', 'Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Argon', 'C', 'medium', 1),
('What is 15 × 6?', '80', '85', '90', '95', 'C', 'medium', 1),
('Who was the first man on the moon?', 'Buzz Aldrin', 'Neil Armstrong', 'John Glenn', 'Yuri Gagarin', 'B', 'medium', 1),
('What is the capital of Spain?', 'Barcelona', 'Valencia', 'Madrid', 'Seville', 'C', 'medium', 1),
('How many days are in a leap year?', '365', '366', '367', '368', 'B', 'medium', 1),
('What is the boiling point of water in Fahrenheit?', '200°F', '212°F', '220°F', '230°F', 'B', 'medium', 1),
('Which continent is the coldest?', 'Arctic', 'Antarctica', 'Asia', 'North America', 'B', 'medium', 1),
('What is the capital of Canada?', 'Toronto', 'Vancouver', 'Ottawa', 'Montreal', 'C', 'medium', 1);

-- Sample Data for Round 2 (Hard Questions)
INSERT INTO questions (text, option_a, option_b, option_c, option_d, correct_option, difficulty, round) VALUES
('What is the least dense element?', 'Helium', 'Hydrogen', 'Lithium', 'Oxygen', 'B', 'hard', 2),
('Which philosophical text begins with the line "Man is born free, and everywhere he is in chains?"', 'The Republic', 'The Social Contract', 'Critique of Pure Reason', 'Leviathan', 'B', 'hard', 2),
('In computing, what does "DNS" stand for?', 'Digital Network Service', 'Domain Name System', 'Data Node Server', 'Distributed Naming Standard', 'B', 'hard', 2),
('Who was the first woman to win a Nobel Prize?', 'Marie Curie', 'Rosalind Franklin', 'Mother Teresa', 'Ada Lovelace', 'A', 'hard', 2),
('Entomology is the science that studies?', 'Behavior of human beings', 'Insects', 'The origin and history of technical and scientific terms', 'The formation of rocks', 'B', 'hard', 2),
('What is the term for a word that reads the same forwards and backwards?', 'Acrostic', 'Anagram', 'Palindromic', 'Spoonerism', 'C', 'hard', 2),
('In relativity, which quantity remains invariant across inertial frames?', 'Velocity', 'Mass', 'Spacetime interval', 'Time', 'C', 'hard', 2),
('Which mathematician formulated the laws of motion and universal gravitation?', 'Albert Einstein', 'Isaac Newton', 'Galileo Galilei', 'Johannes Kepler', 'B', 'hard', 2),
('Which programming paradigm emphasizes functions and immutability?', 'Object-oriented', 'Procedural', 'Functional', 'Imperative', 'C', 'hard', 2),
('What is the study of the behavior of economies on a large scale called?', 'Microeconomics', 'Macroeconomics', 'Sociology', 'Anthropology', 'B', 'hard', 2),
('Which chemical element is used as the primary component of semiconductors?', 'Iron', 'Silicon', 'Copper', 'Gold', 'B', 'hard', 2),
('What is the derivative of sin(x)?', 'cos(x)', '-cos(x)', 'sin(x)', '-sin(x)', 'A', 'hard', 2),
('What does the acronym "OASIS" stand for in literature?', 'Online Archive of Science Information Systems', 'Organization for Advancement of Science and Innovation', 'Open Access Scientific Information Sharing', 'Original Ancient Scientific Information Systems', 'A', 'hard', 2),
('Which theory explains the origin of the universe?', 'Steady State Theory', 'Big Bang Theory', 'Cyclic Model', 'Multiverse Theory', 'B', 'hard', 2),
('Who proposed the theory of evolution?', 'Jean-Baptiste Lamarck', 'Charles Darwin', 'Gregor Mendel', 'Nikola Tesla', 'B', 'hard', 2),
('What is the process by which plants convert light energy into chemical energy?', 'Cellular respiration', 'Photosynthesis', 'Fermentation', 'Oxidation', 'B', 'hard', 2),
('In psychology, what term describes the inability to form new memories?', 'Amnesia', 'Anterograde amnesia', 'Retrograde amnesia', 'Dissociation', 'B', 'hard', 2),
('What is the fourth dimension in physics?', 'Space', 'Time', 'Matter', 'Energy', 'B', 'hard', 2),
('Which artist is famous for cutting off part of his ear?', 'Pablo Picasso', 'Vincent Van Gogh', 'Salvador Dalí', 'Andy Warhol', 'B', 'hard', 2),
('What is the chemical formula for sulfuric acid?', 'H2SO3', 'H2SO4', 'H2S', 'H3SO4', 'B', 'hard', 2),
('Who wrote "One Hundred Years of Solitude"?', 'Jorge Luis Borges', 'Gabriel García Márquez', 'Pablo Neruda', 'Julio Cortázar', 'B', 'hard', 2),
('What does the Gini coefficient measure?', 'Inflation rate', 'Income inequality', 'Economic growth', 'Employment rate', 'B', 'hard', 2),
('In quantum mechanics, what is Planck''s constant approximately equal to?', '6.626 × 10^-34 J·s', '3.14 × 10^-30 J·s', '1.602 × 10^-19 J·s', '9.109 × 10^-31 J·s', 'A', 'hard', 2),
('Which philosopher proposed the categorical imperative?', 'Arthur Schopenhauer', 'Immanuel Kant', 'Georg Hegel', 'Søren Kierkegaard', 'B', 'hard', 2),
('What is the primary function of mitochondria?', 'Protein synthesis', 'ATP production', 'Photosynthesis', 'Cell division', 'B', 'hard', 2),
('Who developed the uncertainty principle?', 'Niels Bohr', 'Werner Heisenberg', 'Max Planck', 'Erwin Schrödinger', 'B', 'hard', 2),
('What is the term for a star that has collapsed into itself?', 'White dwarf', 'Black hole', 'Neutron star', 'Red giant', 'B', 'hard', 2),
('In literature, what is a "bildungsroman"?', 'A tragic novel', 'A coming-of-age novel', 'A detective novel', 'A romantic novel', 'B', 'hard', 2),
('Which country was the first to recognize the universal rights of humans?', 'France', 'USA', 'Switzerland', 'Netherlands', 'B', 'hard', 2),
('What is the primary hormone secreted by the pancreas?', 'Cortisol', 'Insulin', 'Adrenaline', 'Thyroxine', 'B', 'hard', 2),
('Who was the architect of the modern scientific method?', 'Descartes', 'Francis Bacon', 'Galileo', 'Newton', 'B', 'hard', 2),
('What is the concept of "tabula rasa" associated with?', 'Karl Popper', 'John Locke', 'Thomas Hobbes', 'Jean-Jacques Rousseau', 'B', 'hard', 2),
('In medicine, what does "iatrogenic" mean?', 'Self-inflicted illness', 'Illness caused by medical treatment', 'Psychological illness', 'Contagious disease', 'B', 'hard', 2),
('What is the speed of sound in air at room temperature?', '300 m/s', '343 m/s', '500 m/s', '200 m/s', 'B', 'hard', 2),
('Which type of bond is formed between two atoms that share electrons?', 'Ionic bond', 'Covalent bond', 'Metallic bond', 'Hydrogen bond', 'B', 'hard', 2),
('What is the Avogadro number approximately?', '6.022 × 10^23', '3.14 × 10^15', '9.81 × 10^8', '1.38 × 10^-23', 'A', 'hard', 2),
('In economics, what is "stagflation"?', 'Rapid economic growth', 'Stagnation combined with inflation', 'Deflation during recession', 'Inflation during growth', 'B', 'hard', 2),
('Who formulated the laws of planetary motion?', 'Galileo Galilei', 'Johannes Kepler', 'Tycho Brahe', 'Isaac Newton', 'B', 'hard', 2),
('What is the main premise of Occam''s Razor?', 'Complex theories are always wrong', 'Simpler explanations are usually better', 'Multiple entities should be multiplied', 'Entities must never be multiplied', 'B', 'hard', 2),
('In chemistry, what is a "redox" reaction?', 'A reaction that produces red color', 'A reduction-oxidation reaction', 'A reversible reaction', 'A reaction with red catalyst', 'B', 'hard', 2);
