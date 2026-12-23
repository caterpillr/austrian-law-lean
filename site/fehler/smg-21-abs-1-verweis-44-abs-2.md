---
titel: SMG § 21 Abs 1 nennt Ziffern des § 44, die seit 2016 etwas anderes bedeuten
bestimmung: § 21 Abs 1 Suchtmittelgesetz (SMG)
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/SMG/Drogenausgangsstoffe.lean
kurz: Die Sicherstellung von Grundstoffen für Suchtmittel nennt nach einer Neunummerierung nicht mehr das Verkaufen ohne Registrierung.
---

## Wortlaut

§ 21 Abs 1 SMG (`NOR40103131`, unverändert seit 2008) sagt, wann Drogenausgangsstoffe sicherzustellen sind, also Stoffe, aus denen man Suchtmittel herstellen kann. Das ist unter anderem der Fall bei einem schweren Verstoß gegen „§ 44 Abs. 2 Z 2 bis 4 oder Abs. 3 Z 3 bis 5, 9 oder 10“.

## Was ungereimt ist

§ 44 Abs 2 zählt Verstöße gegen eine EU-Verordnung auf. Mit 1. Jänner 2016 wurde die Liste neu gefasst und neu nummeriert. § 21 blieb gleich.

| Ziffer in § 44 Abs 2 | bis 2015 (`NOR40103154`) | seit 2016 (`NOR40193989`) |
| --- | --- | --- |
| Z 2 | Stoff der Kategorie 1 ohne Erlaubnis | kein Verantwortlicher benannt (Kategorie 2) |
| Z 3 | Kategorie 1 an Unbefugte abgegeben | Stoff der Kategorie 1 ohne Erlaubnis |
| Z 4 | Kategorie 2 ohne Registrierung in Verkehr gebracht | Kategorie 1 an Unbefugte abgegeben |
| Z 5 | Dokumentation der Kundenerklärung | Kategorie 2 ohne Registrierung in Verkehr gebracht |

Wer Stoffe der Kategorie 2 ohne Registrierung in Verkehr bringt, fällt nach dem Wortlaut nicht mehr unter § 21. Dafür ist jetzt die fehlende Benennung eines Verantwortlichen erfasst.

## Fassungsgeschichte

Das Budgetbegleitgesetz 2016 (BGBl. I Nr. 144/2015) hat § 44 Abs 2 neu gefasst. Keine seiner Änderungen am SMG betrifft § 21.

## Aussage der Materialien

Die Erläuterungen (821 BlgNR XXV. GP, zu § 44 Abs 2 bis 4a) begründen die Neufassung mit geänderten EU-Verordnungen. § 21 erwähnen sie dort nicht. Dass der Verweis übersehen wurde, ist ein Schluss aus dem Vergleich der Texte, keine Aussage der Materialien.

Rechtsprechung: keine gefunden (RIS am 23. Dezember 2026, Norm § 21 SMG: Rechtssätze der Justiz, VwGH und VfGH ohne Treffer).

## Was das Modell tut

`genannt` in `SMG.Drogenausgangsstoffe` folgt dem Wortlaut: § 44 Abs 2 Z 2 bis 4 in der heutigen Zählung. `smgSicherstellungVerstoss` zeigt, dass Z 5 nicht erfasst ist.
