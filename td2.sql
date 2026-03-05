use GestionMagasin
go 

--1 Q1 declaration des variable 

DECLARE @NomClient varchar(100);
DECLARE @NumCom  int;
DECLARE @DateCom DATETIME;

--1 Q2 &ffectation des variables et affiche 

SELECT @NomClient='issam',@NumCom=1,@DateCom=GETDATE();
print @NomClient
print @NumCom;
print @DateCom;

select *from Commande

--SELECT *
--INTO Commandes_Récentes
--FROM Commande
--WHERE Date_commande >= DATEADD(DAY, -30, GETDATE());

SELECT * FROM Commandes_Récentes;

declare @TotalCommandeClient int ;
begin 
select @TotalCommandeClient =count(*)from Commande where ID_Client=1;
print 'le nombre total de la commande de client numero 1 et =' +CAST(@TotalCommandeClient as varchar);
end


select *from Produit 
select *from Commande
select *from  Ligne_commande

--Q4


USE GestionMagasin;
GO

SELECT p.ID_Produit, p.Nom, SUM(lc.Quantite) AS TotalVendu
INTO Produits_Populaire
FROM Ligne_commande lc
JOIN Produit p ON lc.ID_Produit = p.ID_Produit
GROUP BY p.ID_Produit, p.Nom
HAVING SUM(lc.Quantite) > 5;

-- Vérifier
SELECT * FROM Produits_Populaire;


--Q5
--Q1
SELECT ID_Commande, Date_commande
INTO #CommandesClient3
FROM Commande
WHERE ID_Client = 3;
--Q2
select*from #CommandesClient3
--Q3
SELECT ID_Commande, Date_commande
INTO ##CommandesDernierMois
FROM Commande
WHERE MONTH(Date_commande) > 1;
--Q4 
select*from ##CommandesDernierMois