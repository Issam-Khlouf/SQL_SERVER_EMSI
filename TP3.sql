
USE GestionMagasin;
GO

DECLARE @IDCommande INT = 2;
DECLARE @IDProduit INT = 1;
DECLARE @Quantite INT = 5;
DECLARE @Prix_vente INT = 400;
DECLARE @StockDisponible INT;

SELECT @StockDisponible = Quantite_stock
FROM Stock
WHERE ID_Produit = @IDProduit;

IF @StockDisponible >= @Quantite
BEGIN
    INSERT INTO Ligne_commande(ID_Commande, ID_Produit, Quantite, Prix_vente)
    VALUES (@IDCommande, @IDProduit, @Quantite, @Prix_vente);

    UPDATE Stock
    SET Quantite_stock = Quantite_stock - @Quantite
    WHERE ID_Produit = @IDProduit;

    PRINT 'Commande ajoutée et stock mis à jour';
END
ELSE
BEGIN
    PRINT 'Stock insuffisant';
END
select *from Stock

--ex2
UPDATE Ligne_commande
SET Prix_vente =
    CASE
        WHEN Quantite < 5 THEN Prix_vente
        WHEN Quantite BETWEEN 5 AND 10 THEN Prix_vente * 0.95
        WHEN Quantite > 10 THEN Prix_vente * 0.90
    END
WHERE ID_Commande = 1;


    --ex3
    select *from Paiement
    ALTER TABLE Paiement
ADD Etat_paiement NVARCHAR(20);

UPDATE Paiement
SET Etat_paiement =
CASE
    WHEN (
        SELECT SUM(Somme)
        FROM Paiement p2
        WHERE p2.ID_Commande = Paiement.ID_Commande
    ) >= (
        SELECT SUM(Prix_vente * Quantite)
        FROM Ligne_commande lc
        WHERE lc.ID_Commande = Paiement.ID_Commande
    )
    THEN 'Payée'
    ELSE 'Non payée'
END;

--ex4

select *from Commande

UPDATE Commande
SET Statut = 'Annulée'
WHERE DATEDIFF(DAY, Date_commande, GETDATE()) > 10
AND ID_Commande NOT IN (
    SELECT ID_Commande
    FROM Paiement
);
