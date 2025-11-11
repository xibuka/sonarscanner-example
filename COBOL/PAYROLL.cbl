       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL-CALC.
       AUTHOR. LEGACY-SYSTEM.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMPLOYEE-FILE ASSIGN TO "EMPLOYEE.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  EMPLOYEE-FILE.
       01  EMPLOYEE-RECORD.
           05  EMP-ID              PIC 9(5).
           05  EMP-NAME            PIC X(30).
           05  EMP-SALARY          PIC 9(7)V99.

       WORKING-STORAGE SECTION.
       01  WS-SALARY               PIC 9(7)V99.
       01  WS-TAX                  PIC 9(7)V99.
       01  WS-NET-PAY              PIC 9(7)V99.
       01  WS-PASSWORD             PIC X(20) VALUE "ADMIN123".
       01  WS-EOF                  PIC X VALUE 'N'.

       01  WS-UNUSED-VAR           PIC 9(5).
       01  WS-DEAD-CODE            PIC X(10).

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           OPEN INPUT EMPLOYEE-FILE.
           PERFORM UNTIL WS-EOF = 'Y'
               READ EMPLOYEE-FILE
                   AT END MOVE 'Y' TO WS-EOF
                   NOT AT END PERFORM CALC-SALARY
               END-READ
           END-PERFORM.
           CLOSE EMPLOYEE-FILE.
           STOP RUN.

       CALC-SALARY.
      * Hard-coded values - code smell
           MOVE EMP-SALARY TO WS-SALARY.
           COMPUTE WS-TAX = WS-SALARY * 0.20.
           COMPUTE WS-NET-PAY = WS-SALARY - WS-TAX.
      * No validation on salary amount
      * Division by zero risk
           COMPUTE WS-TAX = 1000 / 0.
           DISPLAY "Employee: " EMP-NAME.
           DISPLAY "Net Pay: " WS-NET-PAY.

       UNUSED-PARAGRAPH.
      * Dead code - never called
           MOVE 100 TO WS-UNUSED-VAR.
           DISPLAY "This code is never executed".
