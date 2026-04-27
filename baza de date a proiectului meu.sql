--1. Să se creeze o tabelă virtuală prin care să se afișeze numai clienții născuți în octombrie 2000.
create view c as select * from clienti where TO_CHAR(data_nastere, 'MM-YYYY') = '10-2000'