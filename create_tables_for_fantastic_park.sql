
CREATE TABLE `fantastic`.`resources` (
  `resource_code` VARCHAR(255) NOT NULL,
  `category` VARCHAR(255) NOT NULL,
  `resource_description` VARCHAR(255) NOT NULL,
  `resource_name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`resource_code`));
  ALTER TABLE `fantastic`.`resources` 
ADD COLUMN `resource_enable` VARCHAR(10) NOT NULL AFTER `resource_name`;


CREATE TABLE `fantastic`.`resources_reservation` (
  `resource_idx` INT NOT NULL,
  `resource_code` VARCHAR(255) NOT NULL,
  `date` DATETIME NOT NULL,
  `start_time` DATETIME NOT NULL,
  `end_time` DATETIME NOT NULL,
  `reservation_usage` VARCHAR(255) NOT NULL,
  `employee_id` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`resource_idx`));


CREATE TABLE `fantastic`.`departments` (
  `department_id` VARCHAR(255) NOT NULL,
  `department_name` VARCHAR(255) NOT NULL,
  `department_description` VARCHAR(4000) NOT NULL,
  `department_sequence` INT NOT NULL,
  PRIMARY KEY (`department_id`));
  
  
  CREATE TABLE fantastic.approval_forms (
   approval_form_code VARCHAR(255) NOT NULL,
   approval_form_name VARCHAR(255) NOT NULL,
   PRIMARY KEY (approval_form_code));
    
CREATE TABLE fantastic.approvals(
   approval_idx INT NOT NULL,
    approval_code VARCHAR(255) NOT NULL,
    employee_id VARCHAR(255) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    content VARCHAR(4000) NOT NULL,
    approval_created_date DATETIME NOT NULL,
    reject_reason VARCHAR(4000) NOT NULL,
    state VARCHAR(255) NOT NULL,
    ofile VARCHAR(255),
    sfile VARCHAR(255),
    remaind_period DATETIME NOT NULL,
    input1 VARCHAR(255),
    input2 VARCHAR(255),
    input3 VARCHAR(255),
    PRIMARY KEY (approval_idx));
    
CREATE TABLE fantastic.approval_states(
   approval_state_idx INT NOT NULL,
    approver_id VARCHAR(255) NOT NULL,
    approval_sequence INT NOT NULL,
    result_date DATETIME,
    approval_state VARCHAR(255),
   PRIMARY KEY (approval_state_idx)
);

CREATE TABLE fantastic.notice_boards (
   notice_idx  INT           NOT NULL,
   employee_id VARCHAR(255)  NOT NULL,
   subject     VARCHAR(100)  NOT NULL,
   content     VARCHAR(4000) NOT NULL,
   hit         INT           NOT NULL DEFAULT 0,
   ofile       VARCHAR(255)  NULL,
   sfile       VARCHAR(255)  NULL,
   `date`      DATETIME      NOT NULL,
   PRIMARY KEY (notice_idx));
   
   
   CREATE TABLE fantastic.calendars(
 shift_id VARCHAR(255) NOT NULL,
 team_name VARCHAR(255) NOT NULL,
 start_time DATETIME NOT NULL,
 end_time DATETIME NOT NULL,
 day_type VARCHAR(10) NOT NULL,
 PRIMARY KEY (shift_id)
);

CREATE TABLE fantastic.event(
 event_idx INT NOT NULL,
 event_date DATE NOT NULL,
 event_time TIME NOT NULL,
 event_title VARCHAR(255) NOT NULL,
 event_content VARCHAR(3000) NOT NULL,
 PRIMARY KEY (event_idx)
);
  