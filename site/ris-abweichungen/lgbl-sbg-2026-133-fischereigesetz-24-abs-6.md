---
titel: Salzburger Fischereigesetz § 24 Abs 6: Im RIS fehlt ab 2027 der letzte Satz zur Information über Elektrobefischungen
fundstelle: [LGBl. Salzburg Nr. 133/2026](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_SA_20261222_133/LGBLA_SA_20261222_133.pdf), ausgegeben am 22. Dezember 2026, Z 14.3
art: Ausgelassener Satz im konsolidierten Text
ris: `LSB40032293` (Gesetzesnummer 20000203), § 24 Abs 6
modul: AustrianLawLean/SbgFischG/Verbote.lean
kurz: Der konsolidierte Text ab 1. Jänner 2027 lässt den neu gefassten letzten Satz von § 24 Abs 6 aus: Notabfischungen sind spätestens am selben Tag zu melden.
---

## Text im RIS

§ 24 Abs 6 (Dokument `LSB40032293`, Abfrage am 31. 12. 2026) hat drei Sätze und endet mit „Die Anforderungen des Abs 3 Z 2 bis 5 und des Abs 5 zweiter Satz gelten sinngemäß.“ Die Fassung bis 31. Dezember 2026 (`LSB40023727`) hat einen vierten Satz zur Information des Landesfischereiverbandes.

## Text im Landesgesetzblatt

LGBl. Nr. 133/2026, Z 14.3: „Im Abs 6 lautet der letzte Satz: „Der Landesfischereiverband ist von Maßnahmen gemäß dem ersten Satz mindestens eine Woche im Voraus, von solchen gemäß dem zweiten Satz spätestens am selben Tag der Notabfischung zu informieren.““ Der Satz wird neu gefasst, nicht gestrichen.

## Was das Modell tut

`SbgFischG.Verbote` rechnet nach der Kundmachung: `spaetestensAmTagSelbst` für Befischungen ab 2027.
