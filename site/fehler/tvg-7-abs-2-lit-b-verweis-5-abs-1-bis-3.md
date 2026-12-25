---
titel: Tiroler Veranstaltungsgesetz nennt beim Verbot die Regel für Gesellschaften nicht mehr
bestimmung: § 7 Abs 2 lit b Tiroler Veranstaltungsgesetz 2003 (TVG)
art: Verweis nach einer Umnummerierung nicht nachgezogen
issue: keines
modul: AustrianLawLean/TirVAG/Untersagung.lean
kurz: Seit Mai 2025 stehen die Voraussetzungen für Gesellschaften in § 5 Abs 4. Die Regel über das Verbot einer Veranstaltung nennt aber weiter nur § 5 Abs 1 bis 3.
---

## Wortlaut

> § 7 Abs 2 lit b TVG (`LTI40049904`): zu untersagen ist, wenn „eine der Voraussetzungen nach § 3, § 5 Abs. 1 bis 3 oder § 6 Abs. 1 nicht vorliegt“.

> § 5 Abs 4 TVG (`LTI40052287`): Meldet eine juristische Person oder eine eingetragene Personengesellschaft an, muss ihr Sitz im Inland oder einem gleichgestellten Staat liegen, und „die zur Vertretung nach außen befugten Personen (Geschäftsführer)“ müssen volljährig, entscheidungsfähig und verlässlich sein.

## Was ungereimt ist

Die Voraussetzungen für Gesellschaften standen früher in § 5 Abs 3 und waren vom Verweis erfasst. Heute steht dort die Ausnahme für Straßenmusik, und die Regel für Gesellschaften ist Abs 4. Nach dem Wortlaut ist eine Anmeldung einer GmbH mit unzuverlässigem Geschäftsführer daher nicht nach lit b zu untersagen. Gemeint ist vermutlich weiterhin auch Abs 4.

Auch § 5 Abs 5 verweist noch auf „Abs. 3 lit. a“, den es nicht gibt. Dieser Verweis steht schon auf einer [eigenen Seite](tvg-32-abs-2-lit-b-verweis-5-abs-5.md).

## Woher der Fehler stammt

LGBl. Nr. 39/2025 (Art I Z 2) fügt in § 5 einen Abs 3 ein und gibt den bisherigen Abs 3 bis 6 die Nummern 4 bis 7. § 7 ändert das Gesetz nicht. Es gilt seit 24. Mai 2025 und enthält keine Übergangsregel. Rechtsprechung dazu haben wir nicht systematisch gesucht.

## Was das Modell tut

`TirVAG.Untersagung.mussUntersagen` gibt für die Anmeldung einer Gesellschaft, bei der die Voraussetzung des Abs 4 fehlt, `offen`.
