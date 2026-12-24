**Transactions**

\------------



\->A transaction is set of SQL operation treat it as single unit of work.

\->Transactions follows ACID properties:

###### A-atomicity					Atomicity:

C-consistency					Ram		sarika

I-isolation					5000		3000

D-Durability					**debit-2000	credit-2000**  {Both operations done-**single unit of work** done}

&#x09;					3000		5000	\[Transaction] savepoint 1.

&#x09;					1000-debit	not credited\[5000 still] rollback to save point 1,so again we **start with after savepoint 1**

&#x09;					**1000-debit	\[credit-1000] + 5000=6000 commit.**



Every transaction must be follow these acid properties.		-debit \[done]	  | commit, -once unit of wrk is done

&#x09;							-credit \[not done]|rollback,--> when transaction is failed after debit \& savepoint--step wise transaction chesinapudu



###### Consistency -data must be valid 		ram	 		sarika	

&#x09;					5000     		1000

&#x09;					**debit-10000		credit-11000 but not valid**

&#x09;					so rollback.



###### Isolation -after complting of one transaction, another transaction will continue.

###### Durability -We can't rollback, once the transaction is commit those changes will sav permenantly after the duration of time.

&#x09;	during the transaction if we lost/fail the operation we can rollback.

* Every transaction start with a Query:

&#x09;		-> START TRANSACTION or BEGIN



* Commit,rollabck,savepoint.E1-----|savepoint1

&#x09;		     E2-----|rollback

&#x09;		     E3-----|



