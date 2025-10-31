CREATE DATABASE MindMetrics;
use MindMetrics;
SHOW TABLES FROM MINDMETRICS;
Desc sessions_assessments;
desc mood_tracker;




-- CREATE TABLE statements
CREATE TABLE IF NOT EXISTS `Users` (
    `user_id` INT NOT NULL,
    `first_name` VARCHAR(255) NOT NULL,
    `last_name` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NOT NULL,
    `date_of_birth` DATETIME NOT NULL,
    `gender` VARCHAR(255) NOT NULL,
    `address` VARCHAR(255) NOT NULL,
    `registration_date` DATETIME NOT NULL,
    `is_active` BOOLEAN NOT NULL,
    PRIMARY KEY (`user_id`)
);

CREATE TABLE IF NOT EXISTS `Doctors` (
    `doctor_id` INT NOT NULL,
    `first_name` VARCHAR(255) NOT NULL,
    `last_name` VARCHAR(255) NOT NULL,
    `specialization` VARCHAR(255) NOT NULL,
    `license_number` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NOT NULL,
    `years_experience` INT NOT NULL,
    `clinic_address` VARCHAR(255) NOT NULL,
    `consultation_fee` DECIMAL(10, 2) NOT NULL,
    `availability_hours` DATETIME NULL,
    PRIMARY KEY (`doctor_id`)
);

CREATE TABLE IF NOT EXISTS `Appointments` (
    `appointment_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `doctor_id` INT NOT NULL,
    `appointment_date` DATETIME NOT NULL,
    `appointment_type` VARCHAR(255) NOT NULL,
    `status` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`appointment_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES `Doctors`(`doctor_id`)
);

CREATE TABLE IF NOT EXISTS `Lifestyle` (
    `lifestyle_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `sleep_hours` DATETIME NOT NULL,
    `exercise_frequency` VARCHAR(255) NOT NULL,
    `diet_type` VARCHAR(255) NOT NULL,
    `smoking_status` VARCHAR(255) NOT NULL,
    `alcohol_consumption` VARCHAR(255) NOT NULL,
    `social_activity_level` VARCHAR(255) NOT NULL,
    `work_hours_per_day` DATETIME NOT NULL,
    `recorded_date` DATETIME NOT NULL,
    `stress_level` INT NOT NULL,
    PRIMARY KEY (`lifestyle_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`)
);

CREATE TABLE IF NOT EXISTS `Symptoms` (
    `symptom_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `symptom_name` VARCHAR(255) NOT NULL,
    `severity_level` INT NOT NULL,
    `frequency` VARCHAR(255) NOT NULL,
    `duration` VARCHAR(255) NOT NULL,
    `recorded_date` DATETIME NOT NULL,
    PRIMARY KEY (`symptom_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`)
);

CREATE TABLE IF NOT EXISTS `Sessions_Assessments` (
    `session_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `doctor_id` INT NOT NULL,
    `session_type` VARCHAR(255) NOT NULL,
    `session_date` DATETIME NOT NULL,
    `duration_minutes` INT NOT NULL,
    `next_session` VARCHAR(255) NOT NULL,
    `session_status` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`session_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES `Doctors`(`doctor_id`)
);

CREATE TABLE IF NOT EXISTS `Medications` (
    `medication_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `doctor_id` INT NOT NULL,
    `medication_name` VARCHAR(255) NOT NULL,
    `dosage` VARCHAR(255) NOT NULL,
    `frequency` VARCHAR(255) NOT NULL,
    `start_date` DATETIME NOT NULL,
    `end_date` DATETIME NULL,
    `is_active` BOOLEAN NOT NULL,
    PRIMARY KEY (`medication_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`)
);

CREATE TABLE IF NOT EXISTS `Mood_Tracker` (
    `mood_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `mood_rating` INT NOT NULL,
    `energy_level` INT NOT NULL,
    `anxiety_level` INT NOT NULL,
    `sleep_quality` INT NOT NULL,
    `record_datetime` DATETIME NOT NULL,
    `Unnamed: 7` DECIMAL(10, 2) NULL,
    `Unnamed: 8` VARCHAR(255) NOT NULL,
    `Unnamed: 9` VARCHAR(255) NOT NULL,
    `Unnamed: 10` VARCHAR(255) NOT NULL,
    `Unnamed: 11` VARCHAR(255) NULL,
    `Unnamed: 12` DECIMAL(10, 2) NULL,
    `Unnamed: 13` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`mood_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`)
);

CREATE TABLE IF NOT EXISTS `Feedbacks` (
    `feedback_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `session_id` INT NOT NULL,
    `rating` INT NOT NULL,
    `satisfaction_level` VARCHAR(255) NOT NULL,
    `would_recommend` BOOLEAN NOT NULL,
    `feedback_date` DATETIME NOT NULL,
    PRIMARY KEY (`feedback_id`),
    FOREIGN KEY (`user_id`) REFERENCES `Users`(`user_id`),
    FOREIGN KEY (`session_id`) REFERENCES `Sessions_Assessments`(`session_id`)
);

show tables from MindMetrics;

-- INSERT statements
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (1, 'Ashley', 'Ruiz', 'ashley.ruiz@mccoy.info', '301.207.3705x0447', '1974-05-30 00:00:00', 'Male', '18313 Wolfe Ridge, Samanthachester, MH 69022', '2022-08-18 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (2, 'Aaron', 'Duncan', 'aaron.duncan@jensen-white.com', '779-976-2161x78474', '1968-06-13 00:00:00', 'Female', '2165 Greene Burgs, Christophertown, PR 58280', '2024-10-17 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (3, 'Kevin', 'Lopez', 'kevin.lopez@kemp.net', '831.539.1751x2749', '1943-08-23 00:00:00', 'Other', '9159 Hicks Valley Apt. 374, Moorefurt, WI 82312', '2023-11-03 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (4, 'Jacqueline', 'Ramirez', 'jacqueline.ramirez@blevins-clark.com', '491.483.1694x500', '1950-09-27 00:00:00', 'Other', '6066 Walker Mountains Apt. 532, North Latashastad, TX 83626', '2024-05-16 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (5, 'Kenneth', 'Hernandez', 'kenneth.hernandez@hughes.biz', '4807360670', '2002-02-08 00:00:00', 'Female', '1965 Eric Mission Suite 993, East Joseph, AZ 50029', '2022-12-16 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (6, 'Michele', 'Mills', 'michele.mills@brewer-ferguson.biz', '6793515656', '1981-01-10 00:00:00', 'Other', '472 Sweeney Locks, North Samuel, TN 64774', '2020-10-19 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (7, 'Robert', 'Burton', 'robert.burton@torres-whitaker.biz', '825.238.7040', '1937-08-17 00:00:00', 'Female', '511 Thomas Key Apt. 899, West David, CT 55710', '2024-02-25 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (8, 'Ronald', 'Rodriguez', 'ronald.rodriguez@collins-alexander.com', '+1-748-474-1525', '1936-08-09 00:00:00', 'Female', '850 Carol Mission, Lake George, ID 43417', '2024-07-03 00:00:00', False);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (9, 'Eugene', 'Ramirez', 'eugene.ramirez@douglas.com', '736.943.2923', '1978-04-10 00:00:00', 'Female', '822 Lauren Crest, South Jessicahaven, DE 07135', '2023-12-29 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (10, 'Edward', 'Flowers', 'edward.flowers@martinez.com', '+1-597-220-1050x57611', '1981-04-28 00:00:00', 'Female', '26659 Best View Suite 427, New Rebeccamouth, FL 19984', '2023-09-21 00:00:00', False);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (11, 'Joshua', 'King', 'joshua.king@baker.com', '238-660-2442', '1969-09-27 00:00:00', 'Male', '49198 Karen Turnpike, Brittanyfurt, AS 06931', '2022-04-26 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (12, 'Austin', 'Carpenter', 'austin.carpenter@perez.com', '(732)589-5062x91068', '1938-01-19 00:00:00', 'Female', '3468 Warren Station Apt. 565, Port Davidport, DE 67686', '2020-12-28 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (13, 'Cody', 'Bonilla', 'cody.bonilla@brewer.info', '866.364.6540x335', '1978-11-23 00:00:00', 'Other', '146 Hubbard Mall Apt. 734, North Shannonmouth, AL 14492', '2021-02-09 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (14, 'Ray', 'Gray', 'ray.gray@richard.com', '428.406.3638x519', '1975-07-14 00:00:00', 'Female', '457 David Place Suite 822, North Michaelburgh, DE 17773', '2023-06-27 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (15, 'Thomas', 'Delacruz', 'thomas.delacruz@stout-maldonado.com', '(475)878-1839x1817', '2005-01-14 00:00:00', 'Female', '7252 Armstrong Via, South Marc, SD 30499', '2024-10-05 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (16, 'Cindy', 'Cruz', 'cindy.cruz@carson.com', '6042460449', '1936-03-15 00:00:00', 'Male', '878 Felicia Keys, North Tara, AS 11045', '2021-11-07 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (17, 'Maria', 'Morrow', 'maria.morrow@gray.net', '807.362.0191', '1977-08-03 00:00:00', 'Male', '653 Chelsea Shoals, West Andrew, HI 48521', '2024-05-05 00:00:00', False);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (18, 'Courtney', 'Thomas', 'courtney.thomas@freeman-young.net', '412.696.8462x69162', '1940-06-01 00:00:00', 'Female', '369 Michelle Rue, Robinsonchester, ND 43788', '2025-04-27 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (19, 'Justin', 'Mccall', 'justin.mccall@morris.org', '688.483.0142x6549', '1976-06-21 00:00:00', 'Female', '44245 Heath Common, Yuhaven, MN 88393', '2020-08-06 00:00:00', True);
INSERT INTO `Users` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `registration_date`, `is_active`) VALUES (20, 'Elizabeth', 'Nichols', 'elizabeth.nichols@banks-jones.com', '(880)790-2194x31846', '1947-11-25 00:00:00', 'Other', '88480 Brittany Parkways Suite 730, East Alexandermouth, LA 48869', '2022-02-20 00:00:00', True);

INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (1, 'Tyler', 'Ross', 'Child Psychiatrist', 'LIC785787', 'tyler.ross@wilson-morris.com', '589.389.0526x5309', 15, '30500 Rebecca Burgs, Thomastown, NM 19879', 81.67, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (2, 'Cameron', 'Sutton', 'Counselor', 'LIC338702', 'cameron.sutton@johnson.net', '+1-308-827-4612x23025', 3, '415 Mack Radial, Taylorborough, VI 47293', 106.25, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (3, 'Ronald', 'Harris', 'Psychologist', 'LIC055786', 'ronald.harris@copeland-thomas.com', '339-244-9639x345', 15, 'USS Rodriguez, FPO AE 35871', 128.19, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (4, 'Amanda', 'Brooks', 'Therapist', 'LIC234403', 'amanda.brooks@harper.info', '848-706-3270', 23, '668 Scott Village, New Jeffrey, AL 74297', 55.65, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (5, 'Keith', 'Vega', 'Counselor', 'LIC342505', 'keith.vega@krause-wallace.com', '+1-657-753-6715x531', 29, '52520 Jacob Corner, West Derekburgh, KS 43656', 248.51, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (6, 'Maria', 'Frazier', 'Psychiatrist', 'LIC983846', 'maria.frazier@vargas.org', '211.732.5215x3356', 19, '887 Brown Radial, South Randyport, MS 51278', 207.14, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (7, 'Tommy', 'Baker', 'Psychiatrist', 'LIC136680', 'tommy.baker@richardson.com', '476.672.6795', 17, '65134 Steven Rest Suite 043, Matthewsland, DC 72169', 246.67, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (8, 'Chad', 'Payne', 'Addiction Specialist', 'LIC028061', 'chad.payne@hansen-harris.com', '292.999.8769x741', 3, '8768 Nicole Hollow, Walkerstad, NM 96909', 64.58, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (9, 'David', 'Rogers', 'Counselor', 'LIC565565', 'david.rogers@gonzalez.info', '001-903-221-0613', 18, '8052 Hill Underpass Suite 776, Hayesland, NY 45025', 261.16, NULL);
INSERT INTO `Doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `license_number`, `email`, `phone`, `years_experience`, `clinic_address`, `consultation_fee`, `availability_hours`) VALUES (10, 'Brett', 'Sanchez', 'Neurologist', 'LIC966404', 'brett.sanchez@burns-russo.com', '+1-223-234-7789x5544', 27, '7959 Hicks Landing, East Francisco, GU 34046', 69.45, NULL);

INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (1, 18, 3, '2025-07-28 00:00:00', 'Initial Consultation', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (2, 12, 10, '2025-07-28 00:00:00', 'Medication Review', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (3, 10, 6, '2025-07-28 00:00:00', 'Initial Consultation', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (4, 2, 5, '2025-07-28 00:00:00', 'Follow-up', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (5, 6, 6, '2025-07-28 00:00:00', 'Medication Review', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (6, 3, 10, '2025-07-28 00:00:00', 'Emergency', 'Cancelled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (7, 16, 9, '2025-07-28 00:00:00', 'Medication Review', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (8, 8, 5, '2025-07-28 00:00:00', 'Emergency', 'Cancelled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (9, 10, 4, '2025-07-28 00:00:00', 'Follow-up', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (10, 1, 1, '2025-07-28 00:00:00', 'Emergency', 'Cancelled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (11, 7, 6, '2025-07-28 00:00:00', 'Medication Review', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (12, 10, 6, '2025-07-28 00:00:00', 'Medication Review', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (13, 9, 7, '2025-07-28 00:00:00', 'Emergency', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (14, 14, 9, '2025-07-28 00:00:00', 'Follow-up', 'Cancelled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (15, 18, 1, '2025-07-28 00:00:00', 'Initial Consultation', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (16, 16, 9, '2025-07-28 00:00:00', 'Emergency', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (17, 8, 7, '2025-07-28 00:00:00', 'Medication Review', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (18, 5, 2, '2025-07-28 00:00:00', 'Initial Consultation', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (19, 12, 9, '2025-07-28 00:00:00', 'Emergency', 'Cancelled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (20, 6, 1, '2025-07-28 00:00:00', 'Emergency', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (21, 15, 2, '2025-07-28 00:00:00', 'Emergency', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (22, 19, 3, '2025-07-28 00:00:00', 'Follow-up', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (23, 20, 4, '2025-07-28 00:00:00', 'Medication Review', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (24, 7, 1, '2025-07-28 00:00:00', 'Follow-up', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (25, 10, 7, '2025-07-28 00:00:00', 'Medication Review', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (26, 1, 3, '2025-07-28 00:00:00', 'Emergency', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (27, 12, 3, '2025-07-28 00:00:00', 'Follow-up', 'Scheduled');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (28, 1, 2, '2025-07-28 00:00:00', 'Medication Review', 'No Show');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (29, 1, 7, '2025-07-28 00:00:00', 'Emergency', 'Completed');
INSERT INTO `Appointments` (`appointment_id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_type`, `status`) VALUES (30, 15, 9, '2025-07-28 00:00:00', 'Medication Review', 'Completed');

INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (1, 4, '1970-01-01 00:00:00.000000009', 'Rarely', 'Paleo', 'Occasional', 'Never', 'Low', '1970-01-01 00:00:00.000000006', '2025-05-27 00:00:00', 1);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (2, 5, '1970-01-01 00:00:00.000000004', 'Never', 'Paleo', 'Occasional', 'Heavily', 'Very Low', '1970-01-01 00:00:00.000000004', '2024-09-17 00:00:00', 1);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (3, 7, '1970-01-01 00:00:00.000000008', 'Rarely', 'Vegetarian', 'Regular', 'Heavily', 'Very Low', '1970-01-01 00:00:00.000000008', '2025-05-07 00:00:00', 1);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (4, 7, '1970-01-01 00:00:00.000000007', 'Never', 'Vegan', 'Occasional', 'Socially', 'Low', '1970-01-01 00:00:00.000000004', '2025-04-13 00:00:00', 9);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (5, 16, '1970-01-01 00:00:00.000000009', 'Never', 'Keto', 'Occasional', 'Heavily', 'Very Low', '1970-01-01 00:00:00.000000009', '2024-11-08 00:00:00', 8);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (6, 8, '1970-01-01 00:00:00.000000005', 'Rarely', 'Omnivore', 'Regular', 'Moderately', 'Low', '1970-01-01 00:00:00.000000007', '2024-10-22 00:00:00', 7);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (7, 12, '1970-01-01 00:00:00.000000005', '3-4 times/week', 'Omnivore', 'Non-smoker', 'Socially', 'Low', '1970-01-01 00:00:00.000000008', '2025-01-29 00:00:00', 5);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (8, 8, '1970-01-01 00:00:00.000000005', '3-4 times/week', 'Paleo', 'Occasional', 'Moderately', 'Very Low', '1970-01-01 00:00:00.000000004', '2025-01-07 00:00:00', 7);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (9, 19, '1970-01-01 00:00:00.000000008', '1-2 times/week', 'Paleo', 'Non-smoker', 'Heavily', 'Low', '1970-01-01 00:00:00.000000002', '2025-01-11 00:00:00', 1);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (10, 3, '1970-01-01 00:00:00.000000007', 'Rarely', 'Paleo', 'Occasional', 'Socially', 'High', '1970-01-01 00:00:00.000000012', '2024-10-25 00:00:00', 3);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (11, 11, '1970-01-01 00:00:00.000000007', 'Rarely', 'Vegan', 'Regular', 'Moderately', 'High', '1970-01-01 00:00:00.000000003', '2025-05-14 00:00:00', 5);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (12, 3, '1970-01-01 00:00:00.000000006', 'Never', 'Keto', 'Non-smoker', 'Socially', 'High', '1970-01-01 00:00:00.000000002', '2025-04-27 00:00:00', 10);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (13, 20, '1970-01-01 00:00:00.000000009', 'Never', 'Keto', 'Occasional', 'Socially', 'High', '1970-01-01 00:00:00.000000005', '2025-07-27 00:00:00', 10);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (14, 11, '1970-01-01 00:00:00.000000006', '1-2 times/week', 'Vegetarian', 'Regular', 'Moderately', 'Medium', '1970-01-01 00:00:00.000000005', '2024-09-04 00:00:00', 7);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (15, 4, '1970-01-01 00:00:00.000000006', 'Rarely', 'Vegan', 'Regular', 'Moderately', 'High', '1970-01-01 00:00:00.000000006', '2024-09-03 00:00:00', 10);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (16, 17, '1970-01-01 00:00:00.000000008', 'Rarely', 'Mediterranean', 'Non-smoker', 'Socially', 'Low', '1970-01-01 00:00:00.000000012', '2024-11-23 00:00:00', 1);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (17, 15, '1970-01-01 00:00:00.000000005', 'Rarely', 'Keto', 'Occasional', 'Heavily', 'Low', '1970-01-01 00:00:00.000000004', '2024-07-28 00:00:00', 7);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (18, 20, '1970-01-01 00:00:00.000000009', 'Rarely', 'Vegetarian', 'Non-smoker', 'Never', 'Very Low', '1970-01-01 00:00:00.000000011', '2025-03-11 00:00:00', 10);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (19, 8, '1970-01-01 00:00:00.000000008', 'Rarely', 'Mediterranean', 'Occasional', 'Never', 'High', '1970-01-01 00:00:00.000000005', '2025-02-25 00:00:00', 6);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (20, 8, '1970-01-01 00:00:00.000000006', 'Rarely', 'Mediterranean', 'Regular', 'Heavily', 'Medium', '1970-01-01 00:00:00.000000007', '2025-05-30 00:00:00', 4);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (21, 5, '1970-01-01 00:00:00.000000006', '3-4 times/week', 'Vegan', 'Occasional', 'Socially', 'High', '1970-01-01 00:00:00.000000008', '2024-12-31 00:00:00', 6);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (22, 16, '1970-01-01 00:00:00.000000005', 'Daily', 'Mediterranean', 'Regular', 'Moderately', 'Medium', '1970-01-01 00:00:00.000000008', '2025-03-22 00:00:00', 4);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (23, 6, '1970-01-01 00:00:00.000000005', 'Daily', 'Omnivore', 'Regular', 'Moderately', 'Medium', '1970-01-01 00:00:00.000000011', '2024-10-18 00:00:00', 5);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (24, 4, '1970-01-01 00:00:00.000000004', '3-4 times/week', 'Paleo', 'Occasional', 'Never', 'Very Low', '1970-01-01 00:00:00.000000005', '2025-04-14 00:00:00', 3);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (25, 7, '1970-01-01 00:00:00.000000007', 'Never', 'Omnivore', 'Occasional', 'Socially', 'Very Low', '1970-01-01 00:00:00.000000004', '2024-11-13 00:00:00', 9);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (26, 19, '1970-01-01 00:00:00.000000006', 'Rarely', 'Mediterranean', 'Regular', 'Heavily', 'Low', '1970-01-01 00:00:00.000000005', '2024-11-06 00:00:00', 2);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (27, 15, '1970-01-01 00:00:00.000000007', 'Rarely', 'Vegetarian', 'Non-smoker', 'Socially', 'High', '1970-01-01 00:00:00.000000002', '2025-02-16 00:00:00', 8);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (28, 4, '1970-01-01 00:00:00.000000008', 'Never', 'Paleo', 'Occasional', 'Socially', 'Medium', '1970-01-01 00:00:00.000000003', '2025-05-13 00:00:00', 7);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (29, 4, '1970-01-01 00:00:00.000000007', 'Never', 'Omnivore', 'Occasional', 'Heavily', 'High', '1970-01-01 00:00:00.000000007', '2024-07-29 00:00:00', 6);
INSERT INTO `Lifestyle` (`lifestyle_id`, `user_id`, `sleep_hours`, `exercise_frequency`, `diet_type`, `smoking_status`, `alcohol_consumption`, `social_activity_level`, `work_hours_per_day`, `recorded_date`, `stress_level`) VALUES (30, 7, '1970-01-01 00:00:00.000000007', 'Rarely', 'Keto', 'Occasional', 'Heavily', 'Low', '1970-01-01 00:00:00.000000012', '2025-04-02 00:00:00', 10);

INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (1, 1, 'Depression', 10, 'Daily', '3 Weeks', '2024-09-30 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (2, 19, 'Depression', 10, 'Daily', '9 Months', '2024-07-30 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (3, 19, 'Depression', 4, 'Daily', '7 Weeks', '2025-01-17 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (4, 3, 'Loss of Appetite', 5, 'Weekly', '4 Days', '2024-10-02 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (5, 18, 'Depression', 7, 'Weekly', '10 Hours', '2025-01-02 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (6, 2, 'Loss of Appetite', 1, 'Occasionally', '9 Days', '2024-11-17 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (7, 6, 'Social Withdrawal', 5, 'Daily', '8 Months', '2025-03-19 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (8, 2, 'Depression', 9, 'Occasionally', '9 Days', '2025-04-27 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (9, 7, 'Concentration Issues', 3, 'Weekly', '4 Months', '2024-08-11 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (10, 17, 'Concentration Issues', 9, 'Daily', '6 Months', '2024-12-03 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (11, 4, 'Social Withdrawal', 1, 'Weekly', '5 Months', '2025-07-12 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (12, 10, 'Social Withdrawal', 7, 'Monthly', '8 Hours', '2024-09-07 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (13, 7, 'Irritability', 6, 'Monthly', '6 Hours', '2025-02-24 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (14, 3, 'Social Withdrawal', 4, 'Occasionally', '1 Hours', '2025-05-28 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (15, 9, 'Loss of Appetite', 5, 'Weekly', '4 Hours', '2025-06-29 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (16, 16, 'Anxiety', 2, 'Monthly', '8 Weeks', '2024-10-13 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (17, 17, 'Panic Attacks', 3, 'Occasionally', '7 Days', '2025-07-27 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (18, 8, 'Loss of Appetite', 4, 'Weekly', '2 Weeks', '2024-10-05 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (19, 9, 'Depression', 4, 'Occasionally', '8 Months', '2025-07-17 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (20, 4, 'Social Withdrawal', 7, 'Weekly', '7 Months', '2025-02-01 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (21, 12, 'Loss of Appetite', 2, 'Occasionally', '5 Months', '2024-09-03 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (22, 13, 'Fatigue', 7, 'Weekly', '5 Days', '2024-11-22 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (23, 4, 'Social Withdrawal', 7, 'Occasionally', '1 Weeks', '2025-03-10 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (24, 8, 'Loss of Appetite', 10, 'Monthly', '1 Weeks', '2024-08-27 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (25, 17, 'Loss of Appetite', 7, 'Daily', '3 Hours', '2025-01-14 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (26, 12, 'Headaches', 1, 'Daily', '1 Days', '2025-03-27 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (27, 14, 'Irritability', 5, 'Monthly', '3 Hours', '2024-11-26 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (28, 10, 'Social Withdrawal', 2, 'Weekly', '9 Days', '2025-02-06 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (29, 20, 'Loss of Appetite', 10, 'Daily', '8 Weeks', '2025-04-06 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (30, 19, 'Irritability', 5, 'Daily', '6 Weeks', '2025-01-07 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (31, 4, 'Insomnia', 4, 'Monthly', '10 Weeks', '2025-01-17 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (32, 1, 'Depression', 4, 'Daily', '3 Weeks', '2025-06-04 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (33, 13, 'Fatigue', 1, 'Weekly', '8 Months', '2025-02-18 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (34, 10, 'Concentration Issues', 8, 'Occasionally', '6 Days', '2025-01-02 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (35, 15, 'Irritability', 8, 'Weekly', '8 Days', '2024-08-23 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (36, 13, 'Anxiety', 10, 'Daily', '9 Months', '2024-10-10 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (37, 3, 'Concentration Issues', 4, 'Monthly', '5 Days', '2025-06-28 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (38, 11, 'Insomnia', 2, 'Monthly', '9 Hours', '2024-10-16 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (39, 4, 'Headaches', 3, 'Occasionally', '2 Weeks', '2024-12-12 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (40, 7, 'Loss of Appetite', 4, 'Monthly', '6 Months', '2024-10-26 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (41, 1, 'Irritability', 10, 'Daily', '5 Days', '2024-12-18 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (42, 2, 'Fatigue', 1, 'Monthly', '7 Months', '2024-11-15 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (43, 15, 'Fatigue', 8, 'Weekly', '6 Days', '2024-12-11 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (44, 9, 'Insomnia', 4, 'Monthly', '4 Weeks', '2024-08-29 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (45, 6, 'Panic Attacks', 6, 'Daily', '10 Days', '2024-12-23 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (46, 16, 'Social Withdrawal', 6, 'Weekly', '10 Months', '2025-03-04 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (47, 19, 'Social Withdrawal', 8, 'Weekly', '3 Days', '2025-05-06 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (48, 8, 'Anxiety', 7, 'Weekly', '9 Hours', '2024-10-01 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (49, 16, 'Social Withdrawal', 8, 'Weekly', '1 Weeks', '2025-05-31 00:00:00');
INSERT INTO `Symptoms` (`symptom_id`, `user_id`, `symptom_name`, `severity_level`, `frequency`, `duration`, `recorded_date`) VALUES (50, 5, 'Depression', 7, 'Daily', '6 Weeks', '2025-03-14 00:00:00');

INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (1, 3, 5, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 90, '2025-09-03 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (2, 12, 5, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 45, '0000-00-00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (3, 12, 7, 'Group Session', '2025-07-28 00:00:00', 90, '0000-00-00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (4, 8, 9, 'Group Session', '2025-07-28 00:00:00', 90, '2025-09-08 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (5, 7, 3, 'Group Session', '2025-07-28 00:00:00', 30, '2025-09-09 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (6, 8, 4, 'Counseling', '2025-07-28 00:00:00', 90, '2025-09-10 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (7, 19, 5, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 60, '2025-09-11 00:00:00', 'Scheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (8, 16, 10, 'Counseling', '2025-07-28 00:00:00', 60, '2025-09-12 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (9, 3, 7, 'Counseling', '2025-07-28 00:00:00', 90, '2025-09-14 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (10, 1, 5, 'Follow-up', '2025-07-28 00:00:00', 90, '2025-09-15 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (11, 2, 4, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 45, '0000-00-00', 'Scheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (12, 13, 10, 'Follow-up', '2025-07-28 00:00:00', 90, '2025-09-18 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (13, 4, 3, 'Counseling', '2025-07-28 00:00:00', 45, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (14, 5, 4, 'Follow-up', '2025-07-28 00:00:00', 60, '2025-09-20 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (15, 10, 10, 'Counseling', '2025-07-28 00:00:00', 45, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (16, 3, 8, 'Counseling', '2025-07-28 00:00:00', 30, '0000-00-00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (17, 8, 2, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 45, '2025-09-24 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (18, 9, 9, 'Group Session', '2025-07-28 00:00:00', 30, '2025-09-26 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (19, 18, 8, 'Counseling', '2025-07-28 00:00:00', 60, '2025-09-28 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (20, 18, 7, 'Group Session', '2025-07-28 00:00:00', 30, '2025-09-29 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (21, 18, 9, 'Follow-up', '2025-07-28 00:00:00', 60, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (22, 13, 8, 'Follow-up', '2025-07-28 00:00:00', 45, '2025-10-02 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (23, 13, 5, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 60, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (24, 9, 9, 'Follow-up', '2025-07-28 00:00:00', 90, '0000-00-00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (25, 6, 8, 'Counseling', '2025-07-28 00:00:00', 90, '2025-10-06 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (26, 12, 6, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 60, '0000-00-00', 'Scheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (27, 16, 3, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 60, '2025-10-10 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (28, 13, 9, 'Follow-up', '2025-07-28 00:00:00', 60, '2025-10-12 00:00:00', 'Scheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (29, 9, 8, 'Therapy', '2025-07-28 00:00:00', 45, '2025-10-13 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (30, 16, 6, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 60, '2025-10-15 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (31, 9, 3, 'Counseling', '2025-07-28 00:00:00', 30, '2025-10-18 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (32, 7, 10, 'Therapy', '2025-07-28 00:00:00', 30, '2025-10-20 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (33, 4, 2, 'Group Session', '2025-07-28 00:00:00', 90, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (34, 14, 9, 'Therapy', '2025-07-28 00:00:00', 60, '2025-10-24 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (35, 8, 8, 'Counseling', '2025-07-28 00:00:00', 60, '2025-10-26 00:00:00', 'Scheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (36, 7, 8, 'Counseling', '2025-07-28 00:00:00', 60, '0000-00-00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (37, 18, 2, 'Psychiatric Evaluation', '2025-07-28 00:00:00', 30, '2025-10-29 00:00:00', 'Cancelled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (38, 2, 4, 'Group Session', '2025-07-28 00:00:00', 45, '2025-10-31 00:00:00', 'Rescheduled');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (39, 6, 7, 'Group Session', '2025-07-28 00:00:00', 90, '2025-09-20 00:00:00', 'Completed');
INSERT INTO `Sessions_Assessments` (`session_id`, `user_id`, `doctor_id`, `session_type`, `session_date`, `duration_minutes`, `next_session`, `session_status`) VALUES (40, 10, 5, 'Counseling', '2025-07-28 00:00:00', 90, '2025-09-20 00:00:00', 'Scheduled');

INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (1, 18, 10, 'Sertraline', '10mg', 'As needed', '2025-02-25 00:00:00', '2026-01-10 00:00:00', True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (2, 7, 6, 'Citalopram', '100mg', 'As needed', '2024-10-13 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (3, 15, 7, 'Lorazepam', '10mg', 'Twice daily', '2025-07-15 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (4, 5, 2, 'Alprazolam', '0.5mg', 'Every other day', '2025-06-02 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (5, 10, 7, 'Alprazolam', '10mg', 'Twice daily', '2024-11-27 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (6, 17, 2, 'Escitalopram', '20mg', 'Every other day', '2024-11-28 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (7, 3, 7, 'Fluoxetine', '5mg', 'Once daily', '2025-02-05 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (8, 4, 4, 'Venlafaxine', '0.5mg', 'As needed', '2025-03-30 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (9, 17, 7, 'Venlafaxine', '20mg', 'Once daily', '2025-06-07 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (10, 13, 1, 'Citalopram', '20mg', 'Twice daily', '2025-02-10 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (11, 7, 2, 'Citalopram', '10mg', 'Once daily', '2025-07-27 00:00:00', NULL, False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (12, 3, 5, 'Citalopram', '100mg', 'As needed', '2025-04-13 00:00:00', '2025-12-12 00:00:00', False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (13, 4, 8, 'Venlafaxine', '20mg', 'Twice daily', '2025-03-11 00:00:00', '2025-11-25 00:00:00', False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (14, 16, 1, 'Fluoxetine', '100mg', 'Once daily', '2025-01-01 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (15, 1, 8, 'Venlafaxine', '5mg', 'Twice daily', '2024-09-27 00:00:00', NULL, False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (16, 19, 5, 'Venlafaxine', '50mg', 'Twice daily', '2025-05-26 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (17, 8, 2, 'Sertraline', '20mg', 'As needed', '2025-03-17 00:00:00', NULL, False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (18, 13, 8, 'Fluoxetine', '20mg', 'Once daily', '2024-11-21 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (19, 14, 1, 'Lorazepam', '10mg', 'Every other day', '2024-11-06 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (20, 7, 4, 'Citalopram', '100mg', 'Every other day', '2025-06-27 00:00:00', NULL, False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (21, 9, 7, 'Lorazepam', '20mg', 'Once daily', '2024-12-27 00:00:00', NULL, False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (22, 9, 8, 'Escitalopram', '5mg', 'Twice daily', '2024-10-02 00:00:00', '2025-10-13 00:00:00', False);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (23, 5, 10, 'Fluoxetine', '100mg', 'Twice daily', '2024-08-21 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (24, 3, 2, 'Escitalopram', '20mg', 'Once daily', '2024-12-13 00:00:00', NULL, True);
INSERT INTO `Medications` (`medication_id`, `user_id`, `doctor_id`, `medication_name`, `dosage`, `frequency`, `start_date`, `end_date`, `is_active`) VALUES (25, 8, 5, 'Bupropion', '0.5mg', 'Once daily', '2024-08-28 00:00:00', NULL, True);

INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (1, 1, 3, 4, 1, 6, '2025-07-28 17:21:07', NULL, '2025-07-28', '17:21:07.651075', '17:21:07', '17:21:07', NULL, '17:21:07');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (2, 16, 10, 4, 6, 3, '2025-07-28 12:37:11', NULL, '2025-07-28', '12:37:11.276657', '12:37:11', NULL, NULL, '12:37:11');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (3, 18, 4, 6, 10, 2, '2025-07-28 19:41:59', NULL, '2025-07-28', '19:41:59.908813', '19:41:59', NULL, NULL, '19:41:59');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (4, 10, 4, 7, 10, 10, '2025-07-28 18:03:47', NULL, '2025-07-28', '18:03:47.509184', '18:03:47', NULL, NULL, '18:03:47');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (5, 13, 5, 2, 1, 1, '2025-07-28 09:03:31', NULL, '2025-07-28', '09:03:31.389349', '09:03:31', NULL, NULL, '09:03:31');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (6, 15, 2, 2, 8, 3, '2025-07-28 05:17:43', NULL, '2025-07-28', '05:17:43.394484', '05:17:43', NULL, NULL, '05:17:43');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (7, 7, 2, 9, 10, 8, '2025-07-28 11:41:50', NULL, '2025-07-28', '11:41:50.174276', '11:41:50', NULL, NULL, '11:41:50');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (8, 20, 2, 5, 2, 8, '2025-07-28 06:28:54', NULL, '2025-07-28', '06:28:54.076620', '06:28:54', NULL, NULL, '06:28:54');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (9, 8, 6, 1, 7, 10, '2025-07-28 02:38:41', NULL, '2025-07-28', '02:38:41.921406', '02:38:41', NULL, NULL, '02:38:41');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (10, 9, 3, 9, 1, 10, '2025-07-28 07:28:09', NULL, '2025-07-28', '07:28:09.926183', '07:28:09', NULL, NULL, '07:28:09');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (11, 16, 7, 7, 9, 9, '2025-07-28 00:16:48', NULL, '2025-07-28', '00:16:48.847635', '00:16:48', NULL, NULL, '00:16:48');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (12, 20, 6, 5, 1, 4, '2025-07-28 03:37:38', NULL, '2025-07-28', '03:37:38.805114', '03:37:38', NULL, NULL, '03:37:38');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (13, 19, 9, 4, 4, 6, '2025-07-28 21:47:51', NULL, '2025-07-28', '21:47:51.139816', '21:47:51', NULL, NULL, '21:47:51');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (14, 4, 2, 8, 1, 1, '2025-07-28 23:29:27', NULL, '2025-07-28', '23:29:27.356307', '23:29:27', NULL, NULL, '23:29:27');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (15, 5, 1, 6, 6, 4, '2025-07-28 01:39:43', NULL, '2025-07-28', '01:39:43.080580', '01:39:43', NULL, NULL, '01:39:43');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (16, 6, 3, 1, 1, 2, '2025-07-28 05:35:46', NULL, '2025-07-28', '05:35:46.727683', '05:35:46', NULL, NULL, '05:35:46');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (17, 4, 4, 5, 4, 10, '2025-07-28 10:42:00', NULL, '2025-07-28', '10:42:00.154172', '10:42:00', NULL, NULL, '10:42:00');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (18, 14, 1, 10, 5, 4, '2025-07-28 11:00:15', NULL, '2025-07-28', '11:00:15.667469', '11:00:15', NULL, NULL, '11:00:15');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (19, 19, 9, 3, 2, 6, '2025-07-28 22:56:45', NULL, '2025-07-28', '22:56:45.821547', '22:56:45', NULL, NULL, '22:56:45');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (20, 5, 5, 6, 10, 9, '2025-07-28 21:14:04', NULL, '2025-07-28', '21:14:04.261062', '21:14:04', NULL, NULL, '21:14:04');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (21, 8, 4, 9, 7, 9, '2025-07-28 08:41:40', NULL, '2025-07-28', '08:41:40.463571', '08:41:40', NULL, NULL, '08:41:40');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (22, 2, 10, 2, 6, 6, '2025-07-28 08:01:10', NULL, '2025-07-28', '08:01:10.468107', '08:01:10', NULL, NULL, '08:01:10');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (23, 3, 7, 7, 3, 1, '2025-07-28 13:54:10', NULL, '2025-07-28', '13:54:10.960796', '13:54:10', NULL, NULL, '13:54:10');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (24, 9, 1, 1, 4, 3, '2025-07-28 06:01:09', NULL, '2025-07-28', '06:01:09.665285', '06:01:09', NULL, NULL, '06:01:09');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (25, 13, 9, 7, 1, 9, '2025-07-28 07:38:37', NULL, '2025-07-28', '07:38:37.860893', '07:38:37', NULL, NULL, '07:38:37');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (26, 4, 6, 8, 3, 10, '2025-07-28 05:30:12', NULL, '2025-07-28', '05:30:12.731808', '05:30:12', NULL, NULL, '05:30:12');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (27, 3, 4, 4, 3, 5, '2025-07-28 03:10:22', NULL, '2025-07-28', '03:10:22.353742', '03:10:22', NULL, NULL, '03:10:22');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (28, 15, 5, 1, 5, 6, '2025-07-28 10:20:14', NULL, '2025-07-28', '10:20:14.732337', '10:20:14', NULL, NULL, '10:20:14');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (29, 5, 5, 7, 2, 3, '2025-07-28 21:10:25', NULL, '2025-07-28', '21:10:25.835637', '21:10:25', NULL, NULL, '21:10:25');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (30, 16, 1, 2, 3, 3, '2025-07-28 16:38:06', NULL, '2025-07-28', '16:38:06.714906', '16:38:06', NULL, NULL, '16:38:06');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (31, 11, 6, 7, 10, 9, '2025-07-28 16:42:26', NULL, '2025-07-28', '16:42:26.801012', '16:42:26', NULL, NULL, '16:42:26');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (32, 3, 7, 6, 8, 6, '2025-07-28 01:53:32', NULL, '2025-07-28', '01:53:32.161111', '01:53:32', NULL, NULL, '01:53:32');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (33, 17, 8, 1, 6, 8, '2025-07-28 07:14:26', NULL, '2025-07-28', '07:14:26.716369', '07:14:26', NULL, NULL, '07:14:26');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (34, 7, 1, 5, 10, 9, '2025-07-28 22:30:45', NULL, '2025-07-28', '22:30:45.196567', '22:30:45', NULL, NULL, '22:30:45');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (35, 14, 2, 5, 3, 7, '2025-07-28 18:54:26', NULL, '2025-07-28', '18:54:26.528546', '18:54:26', NULL, NULL, '18:54:26');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (36, 9, 8, 6, 5, 9, '2025-07-28 20:32:12', NULL, '2025-07-28', '20:32:12.943445', '20:32:12', NULL, NULL, '20:32:12');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (37, 13, 6, 7, 4, 5, '2025-07-28 06:27:03', NULL, '2025-07-28', '06:27:03.679705', '06:27:03', NULL, NULL, '06:27:03');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (38, 6, 2, 1, 5, 10, '2025-07-28 08:30:07', NULL, '2025-07-28', '08:30:07.850847', '08:30:07', NULL, NULL, '08:30:07');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (39, 7, 6, 4, 3, 2, '2025-07-28 05:19:17', NULL, '2025-07-28', '05:19:17.699517', '05:19:17', NULL, NULL, '05:19:17');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (40, 6, 1, 8, 6, 3, '2025-07-28 13:03:05', NULL, '2025-07-28', '13:03:05.570509', '13:03:05', NULL, NULL, '13:03:05');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (41, 16, 7, 5, 8, 10, '2025-07-28 19:54:22', NULL, '2025-07-28', '19:54:22.674496', '19:54:22', NULL, NULL, '19:54:22');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (42, 5, 8, 6, 7, 3, '2025-07-28 06:01:27', NULL, '2025-07-28', '06:01:27.134515', '06:01:27', NULL, NULL, '06:01:27');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (43, 2, 8, 1, 10, 9, '2025-07-28 04:35:56', NULL, '2025-07-28', '04:35:56.556900', '04:35:56', NULL, NULL, '04:35:56');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (44, 7, 2, 10, 4, 1, '2025-07-28 12:59:39', NULL, '2025-07-28', '12:59:39.703700', '12:59:39', NULL, NULL, '12:59:39');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (45, 4, 1, 6, 2, 6, '2025-07-28 08:06:19', NULL, '2025-07-28', '08:06:19.121444', '08:06:19', NULL, NULL, '08:06:19');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (46, 15, 6, 8, 9, 5, '2025-07-28 00:30:46', NULL, '2025-07-28', '00:30:46.844375', '00:30:46', NULL, NULL, '00:30:46');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (47, 14, 3, 6, 1, 10, '2025-07-28 18:26:54', NULL, '2025-07-28', '18:26:54.274776', '18:26:54', NULL, NULL, '18:26:54');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (48, 10, 1, 10, 4, 6, '2025-07-28 18:43:01', NULL, '2025-07-28', '18:43:01.417152', '18:43:01', NULL, NULL, '18:43:01');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (49, 6, 8, 5, 5, 7, '2025-07-28 03:15:38', NULL, '2025-07-28', '03:15:38.451462', '03:15:38', NULL, NULL, '03:15:38');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (50, 19, 8, 9, 8, 10, '2025-07-28 19:01:13', NULL, '2025-07-28', '19:01:13.388338', '19:01:13', NULL, NULL, '19:01:13');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (51, 12, 3, 6, 6, 1, '2025-07-28 10:16:05', NULL, '2025-07-28', '10:16:05.547483', '10:16:05', NULL, NULL, '10:16:05');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (52, 17, 10, 7, 9, 5, '2025-07-28 02:35:42', NULL, '2025-07-28', '02:35:42.865206', '02:35:42', NULL, NULL, '02:35:42');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (53, 1, 2, 2, 5, 7, '2025-07-28 18:50:53', NULL, '2025-07-28', '18:50:53.865234', '18:50:53', NULL, NULL, '18:50:53');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (54, 18, 10, 7, 6, 4, '2025-07-28 16:19:21', NULL, '2025-07-28', '16:19:21.076997', '16:19:21', NULL, NULL, '16:19:21');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (55, 1, 9, 10, 4, 4, '2025-07-28 18:32:52', NULL, '2025-07-28', '18:32:52.140530', '18:32:52', NULL, NULL, '18:32:52');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (56, 20, 6, 2, 3, 1, '2025-07-28 18:22:01', NULL, '2025-07-28', '18:22:01.835377', '18:22:01', NULL, NULL, '18:22:01');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (57, 19, 5, 3, 5, 3, '2025-07-28 01:44:49', NULL, '2025-07-28', '01:44:49.257268', '01:44:49', NULL, NULL, '01:44:49');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (58, 4, 10, 9, 4, 7, '2025-07-28 11:16:33', NULL, '2025-07-28', '11:16:33.375675', '11:16:33', NULL, NULL, '11:16:33');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (59, 11, 5, 10, 4, 8, '2025-07-28 15:53:42', NULL, '2025-07-28', '15:53:42.471363', '15:53:42', NULL, NULL, '15:53:42');
INSERT INTO `Mood_Tracker` (`mood_id`, `user_id`, `mood_rating`, `energy_level`, `anxiety_level`, `sleep_quality`, `record_datetime`, `Unnamed: 7`, `Unnamed: 8`, `Unnamed: 9`, `Unnamed: 10`, `Unnamed: 11`, `Unnamed: 12`, `Unnamed: 13`) VALUES (60, 8, 1, 2, 8, 2, '2025-07-28 09:30:26', NULL, '2025-07-28', '09:30:26.034117', '09:30:26', NULL, NULL, '09:30:26');

INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (1, 17, 19, 4, 'Neutral', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (2, 13, 20, 5, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (3, 7, 24, 3, 'Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (4, 5, 29, 5, 'Neutral', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (5, 1, 2, 3, 'Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (6, 17, 19, 1, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (7, 9, 15, 1, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (8, 14, 21, 1, 'Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (9, 7, 16, 5, 'Neutral', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (10, 13, 32, 5, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (11, 7, 32, 2, 'Neutral', False, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (12, 13, 13, 2, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (13, 6, 35, 3, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (14, 19, 14, 4, 'Neutral', False, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (15, 5, 33, 2, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (16, 2, 25, 1, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (17, 12, 13, 2, 'Dissatisfied', False, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (18, 18, 17, 5, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (19, 6, 15, 3, 'Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (20, 4, 34, 5, 'Very Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (21, 2, 7, 5, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (22, 5, 19, 5, 'Very Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (23, 12, 19, 1, 'Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (24, 2, 13, 2, 'Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (25, 14, 18, 4, 'Satisfied', False, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (26, 1, 38, 2, 'Satisfied', False, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (27, 10, 3, 1, 'Satisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (28, 17, 22, 1, 'Neutral', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (29, 8, 15, 4, 'Dissatisfied', True, '2025-07-28 00:00:00');
INSERT INTO `Feedbacks` (`feedback_id`, `user_id`, `session_id`, `rating`, `satisfaction_level`, `would_recommend`, `feedback_date`) VALUES (30, 18, 35, 3, 'Dissatisfied', True, '2025-07-28 00:00:00');



select * from users;
select * from mood_tracker;

ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 7`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 8`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 9`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 10`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 11`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 12`;
ALTER TABLE mood_tracker DROP COLUMN `Unnamed: 13`;
SHOW COLUMNS FROM mood_tracker;






-- 1.  **Question:** Retrieve the `first_name` and `last_name` of all users who have had at least one appointment with a doctor specializing in 'Psychiatrist'.
    -- **SQL Query:** sql
    SELECT first_name, last_name
    FROM Users
    WHERE user_id IN (
        SELECT user_id
        FROM Appointments
        WHERE doctor_id IN (
            SELECT doctor_id
            FROM Doctors
            WHERE specialization = 'Psychiatrist'
        )
    );
    

-- 2.  Question: Find the `email` addresses of doctors who have appointments scheduled with users who registered after '2023-01-01'.
-- **SQL Query:** sql
    SELECT email
    FROM Doctors
    WHERE doctor_id IN (
        SELECT doctor_id
        FROM Appointments
        WHERE user_id IN (
            SELECT user_id
            FROM Users
            WHERE registration_date > '2023-01-01'
        )
    );

-- 3.  Question: List the `symptom_name` and `severity_level` for symptoms recorded by users who have a 'Low' social activity level.
-- **SQL Query:** sql
    SELECT symptom_name, severity_level
    FROM Symptoms
    WHERE user_id IN (
        SELECT user_id
        FROM Lifestyle
        WHERE social_activity_level = 'Low'
    );

-- 4. Question: Get the `medication_name` and `dosage` for medications prescribed to users who have a 'Completed' appointment status.
--   **SQL Query:** sql
    SELECT medication_name, dosage
    FROM Medications
    WHERE user_id IN (
        SELECT user_id
        FROM Appointments
        WHERE status = 'Completed'
    );




### Join Questions

-- 1.  Question: Retrieve the `first_name` and `last_name` of users along with the `first_name` and `last_name` of the doctors they have appointments with.
-- SQL Query: sql
    SELECT U.first_name AS user_first_name, U.last_name AS user_last_name,
           D.first_name AS doctor_first_name, D.last_name AS doctor_last_name
    FROM Users U
    JOIN Appointments A ON U.user_id = A.user_id
    JOIN Doctors D ON A.doctor_id = D.doctor_id;

-- 2.  Question: List all users who have recorded symptoms, along with the `symptom_name` and `severity_level` of their symptoms.
-- SQL Query: sql
    SELECT U.first_name, U.last_name, S.symptom_name, S.severity_level
    FROM Users U
    JOIN Symptoms S ON U.user_id = S.user_id;


-- 3.  Question: Find the `medication_name` and `dosage` for all medications, along with the `first_name` and `last_name` of the users they are prescribed to.
-- SQL Query: sql
    SELECT M.medication_name, M.dosage, U.first_name, U.last_name
    FROM Medications M
    JOIN Users U ON M.user_id = U.user_id;
    

-- 4.  Question: Display the `session_type` and `session_date` from `Sessions_Assessments` along with the `first_name` of the user and the `specialization` of the doctor involved in each session.
-- SQL Query: sql
    SELECT SA.session_type, SA.session_date, U.first_name AS user_first_name, D.specialization
    FROM Sessions_Assessments SA
    JOIN Users U ON SA.user_id = U.user_id
    JOIN Doctors D ON SA.doctor_id = D.doctor_id;




