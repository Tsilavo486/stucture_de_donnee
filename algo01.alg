<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="SI (r[j]>r[j+1]) ALORS" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctetat="inactif" fctcode=""/>
    <F2 F2etat="inactif" F2defaut="" F2para="" F2lignes=""/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param nbDecimales="8" epaisseurPoint="2" arrondiAuto="vrai" maxBoucle="500000" epaisseurLigne="2" totalBoucles="5000000" totalAffichages="1000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#n" algoitem="n EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#somme" algoitem="somme EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#moyenne" algoitem="moyenne EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max" algoitem="max EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min" algoitem="min EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmin" algoitem="posmin EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmax" algoitem="posmax EST_DU_TYPE NOMBRE"/>
        <item code="1#LISTE#r" algoitem="r EST_DU_TYPE LISTE"/>
        <item code="1#NOMBRE#j" algoitem="j EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#temp" algoitem="temp EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#entrez la valeur de n#0" algoitem="AFFICHER &quot;entrez la valeur de n&quot;"/>
        <item code="2#n#pasliste" algoitem="LIRE n"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="4#entrez l'element i#0" algoitem="AFFICHER &quot;entrez l'element i&quot;"/>
            <item code="2#r#i" algoitem="LIRE r[i]"/>
            <item code="5#somme#somme+r[i]#pasliste" algoitem="somme PREND_LA_VALEUR somme+r[i]"/>
            <item code="5#moyenne#somme/n#pasliste" algoitem="moyenne PREND_LA_VALEUR somme/n"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#max#r[1]#pasliste" algoitem="max PREND_LA_VALEUR r[1]"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="6#r[i]>max" algoitem="SI (r[i]>max) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#max#r[i]#pasliste" algoitem="max PREND_LA_VALEUR r[i]"/>
                <item code="5#posmax#i#pasliste" algoitem="posmax PREND_LA_VALEUR i"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#min#r[1]#pasliste" algoitem="min PREND_LA_VALEUR r[1]"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="6#r[i]&lt;min" algoitem="SI (r[i]&lt;min) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#min#r[i]#pasliste" algoitem="min PREND_LA_VALEUR r[i]"/>
                <item code="5#posmin#i#pasliste" algoitem="posmin PREND_LA_VALEUR i"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#la somme est #0" algoitem="AFFICHER &quot;la somme est &quot;"/>
        <item code="3#somme#1#pasliste" algoitem="AFFICHER somme"/>
        <item code="4#la moyenne est #0" algoitem="AFFICHER &quot;la moyenne est &quot;"/>
        <item code="3#moyenne#1#pasliste" algoitem="AFFICHER moyenne"/>
        <item code="4#la valeur max est #0" algoitem="AFFICHER &quot;la valeur max est &quot;"/>
        <item code="3#max#1#pasliste" algoitem="AFFICHER max"/>
        <item code="4#la valeur min est #0" algoitem="AFFICHER &quot;la valeur min est &quot;"/>
        <item code="3#min#1#pasliste" algoitem="AFFICHER min"/>
        <item code="4#la position max est #0" algoitem="AFFICHER &quot;la position max est &quot;"/>
        <item code="3#posmax#1#pasliste" algoitem="AFFICHER posmax"/>
        <item code="4#la position min est #0" algoitem="AFFICHER &quot;la position min est &quot;"/>
        <item code="3#posmin#1#pasliste" algoitem="AFFICHER posmin"/>
        <item code="12#i#0#n-2" algoitem="POUR i ALLANT_DE 0 A n-2">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#j#0#n-i-2" algoitem="POUR j ALLANT_DE 0 A n-i-2">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#r[j]>r[j+1]" algoitem="SI (r[j]>r[j+1]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#temp#r[j]#pasliste" algoitem="temp PREND_LA_VALEUR r[j]"/>
                    <item code="5#r#r[j+1]#j" algoitem="r[j] PREND_LA_VALEUR r[j+1]"/>
                    <item code="5#r#temp#j+1" algoitem="r[j+1] PREND_LA_VALEUR temp"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#l'ordre croissante pour votre serie nombre est#0" algoitem="AFFICHER &quot;l'ordre croissante pour votre serie nombre est&quot;"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#r#1#i" algoitem="AFFICHER r[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="12#i#0#n-2" algoitem="POUR i ALLANT_DE 0 A n-2">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#j#0#n-i-2" algoitem="POUR j ALLANT_DE 0 A n-i-2">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#r[j]&lt;r[j+1]" algoitem="SI (r[j]&lt;r[j+1]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#temp#r[j]#pasliste" algoitem="temp PREND_LA_VALEUR r[j]"/>
                    <item code="5#r#r[j+1]#j" algoitem="r[j] PREND_LA_VALEUR r[j+1]"/>
                    <item code="5#r#temp#j+1" algoitem="r[j+1] PREND_LA_VALEUR temp"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#l'ordre décroissante de votre serie de n est #1" algoitem="AFFICHER &quot;l'ordre décroissante de votre serie de n est &quot;"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#r#1#i" algoitem="AFFICHER r[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
