       IDENTIFICATION DIVISION.
       PROGRAM-ID. ACCTFILE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT INPUT2 ASSIGN TO INPUT2.
           SELECT CREDIT01 ASSIGN TO CREDIT01.
           SELECT DEBIT001 ASSIGN TO DEBIT001.
       DATA DIVISION.
       FILE SECTION.
       FD INPUT2.
       01 ACCT-REC.
          05 ACCT-NUMBER PIC 9(5).
          05 ACCT-TYPE PIC X(1).
          05 ACCT-AMOUNT PIC 9(6).
       FD CREDIT01.
          01 CREDIT-REC PIC X(12).
       FD DEBIT001.
       01 DEBIT-REC PIC X(12).
       WORKING-STORAGE SECTION.
       01 EOF PIC X VALUE 'N'.
       PROCEDURE DIVISION.
           OPEN INPUT INPUT2
           OPEN OUTPUT CREDIT01 DEBIT001
           PERFORM UNTIL EOF = 'Y'
              READ INPUT2 AT END MOVE 'Y' TO EOF
              NOT AT END
                IF ACCT-TYPE = 'C'
                   STRING ACCT-NUMBER ACCT-AMOUNT
                                  DELIMITED SIZE INTO CREDIT-REC
                   WRITE CREDIT-REC
                ELSE
                   STRING ACCT-NUMBER ACCT-AMOUNT
                                  DELIMITED SIZE INTO DEBIT-REC
                   WRITE DEBIT-REC
                END-IF
              END-READ
           END-PERFORM

           CLOSE INPUT2 CREDIT01 DEBIT001

           STOP RUN.