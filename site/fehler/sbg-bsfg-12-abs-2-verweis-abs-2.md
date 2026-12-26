---
titel: Salzburg, Bergsportführergesetz § 12 Abs 2 verweist auf sich selbst
bestimmung: § 12 Abs 2 Salzburger Bergsportführergesetz
art: Verweis auf den falschen Absatz (gemeint ist offenbar Abs 1)
issue: keines
modul: AustrianLawLean/SbgBSFG/Pflichten.lean
kurz: Die Regel über den Ersatz einer versäumten Fortbildung nennt die Pflicht „nach Abs 2“, also sich selbst. Die Pflicht zur Teilnahme steht in Abs 1.
---

## Wortlaut

§ 12 Abs 2 (`LSB40012271`): „Kann ein Bergsportführer aus gesundheitlichen, beruflichen oder sonstigen triftigen Gründen jene Fortbildungsveranstaltung nicht besuchen, an der er zur Erfüllung seiner Verpflichtung nach Abs 2 teilnehmen müsste, hat er an der nächsten Fortbildungsveranstaltung teilzunehmen.“

§ 12 Abs 1: „Bergsportführer sind verpflichtet, alle zwei Jahre an einer vom Salzburger Bergsportführerverband durchzuführenden Fortbildungsveranstaltung teilzunehmen.“

Derselbe Wortlaut des Abs 2 steht in der Kundmachung im Landesgesetzblatt Nr 24/2011 (Dokument LGBL_SA_20110228_24 im RIS).

## Was ungereimt ist

Abs 2 begründet keine Verpflichtung, zu deren Erfüllung man eine Veranstaltung besuchen müsste. Er regelt den Fall, dass man eine solche Veranstaltung nicht besuchen kann. Die Verpflichtung steht in Abs 1.

## Folge

Wer den Absatz liest, erkennt, dass Abs 1 gemeint ist.

## Was das Modell tut

`SbgBSFG.Pflichten.fortbildung` liest den Verweis als Verweis auf Abs 1: Bei triftigem Grund ist an der nächsten Fortbildungsveranstaltung teilzunehmen.
