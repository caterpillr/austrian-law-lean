# Review: Landes-Sozialhilfe und Mindestsicherung Tirol, Oberösterreich, Kärnten

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.

Geprüfte Dateien: `AustrianLawLean/TMSG/Anspruch.lean`, `AustrianLawLean/TMSG/Leistungen.lean`, `AustrianLawLean/OoeSHG/Anspruch.lean`, `AustrianLawLean/KtnSHG/Anspruch.lean`, `AustrianLawLean/KtnSHG/Lebensunterhalt.lean`, `AustrianLawLean/Fragen/SozialhilfeLaender3.lean`. Quellen: RIS-Texte (Abruf 15. Dezember 2026).

## Befunde und Erledigung

| # | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | MSG Tir § 3 Abs 4 lit e (Touristen) und lit f (volljährige Studierende ohne Erwerb) fehlten in `ausgeschlossen`. | Felder `tourist`, `studierendOhneErwerb` ergänzt, in `ausgeschlossen` aufgenommen. |
| 2 | 2 | K-SHG § 6 Abs 7 gilt für §§ 18 bis 20 auch gegen Abs 1 bis 5; die Befunde sagten „nur Abs 3 und 4“. | Befund auf §§ 12 bis 17 eingegrenzt; Nicht-modelliert-Punkt für §§ 18 bis 20 ergänzt. |
| 3 | 2 | Kärnten-Frage: Summe mit dritter Erwachsener ohne Kind genannt (1 850 Euro). | Antwort auf 2 060 Euro korrigiert, Satz `frage_ktn_haushalt` um den Fall mit Kind ergänzt. |
| 4 | 3 | Tirol-Kaution: 110 % als „Ja“ beantwortet, obwohl 100 bis 115 % nur anteilig gilt. | Frage auf 116 % umgestellt (Ausschluss), Antwort nennt die anteilige Kürzung als nicht modelliert. |
| 5 | 3 | Oö. Gleichstellung nach § 6 Abs 4 Satz 2 fehlt im Modell. | In Nicht-modelliert und in der Frage vermerkt. |
| 6 | 3 | Tirol § 3 Abs 3 (Privatrecht) in der Antwort nicht erwähnt. | In Nicht-modelliert und in der Frage vermerkt. |
| 7 | 3 | K-SHG Abs 7 verlangt rechtmäßigen Aufenthalt; fehlte. | Feld `rechtmaessig` ergänzt, Ausnahme nur bei rechtmäßigem Aufenthalt (`ausnahme`). |
| 8 | 4 | K-SHG Z 7 ohne die Bedingung „keine Leistungen nach diesem Gesetz“. | Feldbeschreibung ergänzt. |
| 9 | 4 | Befund nannte `gleichstellung_offen_bleibt_offen`, der Satz heißt `gleichstellung_nur_vor_frist`. | Name korrigiert. |
| 10 | 4 | Sechsmonatssperre im Befund als bewiesen dargestellt. | Befund auf „Zahl im Modell, keine Rechnung über die Zeit“ umformuliert. |
| 11 | 4 | Monotonie-Befund für Kärnten zu allgemein. | Befund auf den nachgerechneten Übergang 2 → 3 eingegrenzt; allgemeine Aussage als nicht bewiesen benannt. |
| 12 | 4 | Oö. § 19-Befund ohne Notlage- und Bereitschaftsvorbehalt. | Vorbehalt im Befund ergänzt. |
| 13 | 4 | Beispielbetrag 1 229,89 Euro ohne Fundstelle. | Als angenommenes Beispiel gekennzeichnet. |
| 14 | 4 | Befund zur Jahresgrenze (12 × 15 = 180) als Aussage über das Gesetz. | Als reine Rechnung formuliert; Lesart nicht angenommen. |

Geprüft und korrekt (Subagent): Zitate im Kopf gegen RIS-Texte; Dokumentnummern; Grenzen 59/60 Monate; Vorrang feststehender Ausschlüsse; Zuweisungslogik; Cent-Grenzen (18 448/18 449; 115 000/115 001); K-SHG-Prozentsätze; Oö-Fallreihenfolge in `form`; Kleene-Verknüpfungen.

Keine Befunde der Klasse 1.
