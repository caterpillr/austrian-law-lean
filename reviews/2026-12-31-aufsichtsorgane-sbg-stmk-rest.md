# Review: Aufsichtsorgane Salzburg und Steiermark (Wacheorgane, Berg- und Naturwacht, Gewässeraufsicht)

**Kurzurteil:** Die Kernschwellen (sechs Monate, ein Monat, zwei Übertretungen, Hälfte, Tilgung je Buchstabe) stimmen. Drei Fehler sind zu beheben (eine verdrehte Antwort, eine fehlende Voraussetzung, ein falsches „nein“), dazu fehlende Ausnahmen und Testlücken.

## Befunde (Klasse · Datei · Deklaration · Fundstelle · Fehler)

Kürzel: W = `SbgWacheorganeG/Wacheorgane.lean`, B = `SbgBergNaturwachtV/Bestellung.lean`, S = `StmkGewaesserAufsichtG/Bestellung.lean`, F = `Fragen/AufsichtsorganeSbgStmk.lean`.

- 1 · F · `fr_aufs_frage_sbg_staatsbuergerschaft` · BNWV § 3 Abs 1 lit a · Auf „Ist das ein Hindernis?“ lautet die Antwort „Nein, dann sind die Voraussetzungen nicht erfüllt“; richtig ist „Ja“.
- 1 · B · `beschlussfaehig` · BNWV § 22 Abs 1 · Die Voraussetzung „nach ordnungsgemäßer Einberufung“ fehlt, sodass auch ein nicht ordnungsgemäß einberufenes Organ als beschlussfähig gilt.
- 1 · W · `voraussetzungen`, `Bewerber.staatsbuerger` · LWOG § 2 Abs 4 · Ohne Staatsbürgerschaft liefert das Modell immer `nein`, obwohl Abs 4 bestimmte Jagd-, Forst- und Fischereischutzorgane ohne sie zulässt (unter „Nicht modelliert“ genannt, aber das Ergebnis bleibt falsch).
- 2 · B · Kopf „Annahmen“, `Bewerber.eignung` · LWOG § 1 und § 2 Abs 2 · Dass das LWOG die allgemeine Stellung der Wacheorgane auch für den Naturschutz regelt (vorbehaltlich besonderer Bestimmungen), wird nicht erwogen, womit der zwingende Ausschluss des § 2 Abs 2 fehlt; der angeführte § 5 Abs 3 BNWV betrifft nur den Dienstausweis.
- 2 · B · Kopf „Geltungsbeginn“ · § 22, § 23 Abs 3 · „Vor diesen Tagen liefern die Funktionen `offen`“ trifft auf `beschlussfaehig` und `untersagungMoeglich` nicht zu, die keinen Stichtag haben.
- 2 · B · Kopf „Nicht modelliert“, § 7 · BNWV § 7 Abs 2 · Die Befugnisse sind keine bloßen „Ermessensfragen“, sondern haben rechenbare Voraussetzungen (frische Tat oder dringender Verdacht, §§ 35 und 36 VStG, Verfallsgegenstände).
- 2 · S · `verlust` (`umstandEingetreten`), Kopf „Annahmen“ · § 7 lit c · Der Text nennt Umstände, die „eintreten oder bekannt werden“; Parametername und Annahme verlangen nur den eingetretenen, sodass ein nachträglich bekannt gewordener alter Umstand verloren geht.
- 2 · S · Kopf „Nicht modelliert“, `kenntnisNachweis` · § 9 Abs 2 zweiter und dritter Satz · Bei Wiederbestellung früher bundesrechtlich bestellter Organe kann vom Kenntnisnachweis abgesehen werden; der Text setzt dafür keine Frist, „durch Zeitablauf erledigt“ ist nicht belegt und `kenntnisse = nein` ergibt trotzdem `nein`.
- 2 · S · `Uebertretung.unvereinbar`, `Verurteilung.geldstrafeEntsprechend` · § 2 Abs 2 lit b und c · Die Wertungen „unvereinbar erscheint“ und „entsprechende Geldstrafe“ sind `Bool`, ein offener Fall ist nicht darstellbar.
- 2 · F · `fr_aufs_frage_sbg_verurteilung` · LWOG § 2 Abs 2 · Die Frage nennt nicht, dass die Tat nicht nur auf Verlangen des Verletzten verfolgt wird; ohne diese Bedingung ist das „Nein“ nicht gedeckt.
- 2 · F · `fr_aufs_frage_sbg_schulungen` · BNWV § 23 Abs 2 · Gefragt und geantwortet wird „kann“ bzw. „rechtfertigt“, der Text sagt „ist zu entheben“ (Pflicht).
- 2 · B · Beispiele · § 3 Abs 1 lit b, § 23 Abs 2 und 3 · Nie erreicht werden `nein` bei fehlender Eigenberechtigung, `nein` der Enthebung, `ja` und `offen` der Untersagung.
- 2 · S · Beispiele · § 2 Abs 1, § 2 Abs 2 lit b, § 3 Abs 2, § 7 lit c · Kein Satz prüft den Entfall des Nachweises (`baudienstPruefung = true`), den Geldstrafen-Zweig, die Rücknahme mit Umstand (`ja`) oder ein `nein` wegen fehlender Tatsache.
- 2 · W · Beispiele · § 2 Abs 1, § 8 Abs 3 · Kein Satz prüft `nein` wegen fehlender Staatsbürgerschaft oder Eigenberechtigung und kein `ja` der Untersagung.
- 3 · W · Kopf „Nicht modelliert“ · § 1, § 3; § 2 Abs 1 und 4; § 13 · §§ 1 und 3 fehlen in der Liste; „die vier Voraussetzungen Z 2 bis Z 4“ sind drei; „den Jagdrevier“; § 13 betrifft auch 2002 und 2016, nicht nur den Anhang 2025.
- 3 · B · `bnw_zwei_ausfaelle_enthebung` · § 23 Abs 2 · Der Docstring-Schluss „sobald vor dem 1. September 2017 nicht gerechnet wird“ ist unverständlich.
- 3 · B · Kopf „Geltungsbeginn“ · § 26 Abs 4 · Die Novelle 2006 änderte nach dem Text nur § 3 Abs 2 und 4, nicht Abs 1; „§ 3 gilt seit 2006“ meint höchstens den Stand des Dokuments.
- 3 · S · Kopf „Nicht modelliert“ und „Wortlaut“ · § 2 Abs 1 lit c, § 7 lit b · Ein Anführungszeichen ist verirrt; die Verweise auf „§ 3 Abs. 1“ (regelt Kenntnisse) und „§ 1 Abs. 1“ (§ 1 hat keine Absätze) gehen schief und sind nicht vermerkt.
- 3 · F · `fr_aufs_frage_sbg_enthebung_wegfall`, `fr_aufs_frage_stmk_verbrechen` · · Sprachfehler („Sie seines Amtes entheben“; „Wer … verurteilt wurde und die Strafe nicht getilgt ist“).

## Geprüft und richtig

- LWOG § 2 Abs 2: Grenze 5/6 Monate, Vorsatz, Rechtskraft, Verlangensdelikt, Tilgung; zweiter Satz bleibt Wertung; § 8 Abs 2 und 3 samt „kann“ und Notwendigkeit.
- BNWV § 22 Abs 1: genau die Hälfte genügt, halbe Stunde „jedenfalls“; § 23 Abs 2: ein Versäumnis lässt die Wertung offen, zwei genügen, Wegfall zwingt; Stichtag 1. September 2017 deckt sich mit § 26 Abs 5; Verweis in § 3 Abs 1 lit a als Eingabe übernommen.
- Stmk § 2 Abs 2: „insbesondere“ nur als hinreichender Grund, Schlussteil wirkt auf a, b und c, bei c zählen nur ungetilgte Strafen; § 7: ohne Grund `offen` statt `nein`.
- Die wörtlichen Zitate der Modulköpfe stimmen mit den Gesetzestexten überein.
- Nicht aus den Gesetzestexten prüfbar: die Stichtage 1. Jänner 2002 (LWOG §§ 2, 8) und 27. Mai 1987 (Stmk), die Dokumentnummern und die Angaben zur Rechtsprechungssuche.

## Erledigung

| Befund | Klasse | Erledigung |
|---|---|---|
| Frage zur Staatsbürgerschaft (Berg- und Naturwacht): Antwort „Nein“ statt „Ja“ | 1 | Frage neu gefasst; Antwort „Ja, dann sind die Voraussetzungen nicht erfüllt“; der Satz prüft `= nein`. |
| Beschlussfähigkeit ohne ordnungsgemäße Einberufung | 1 | `beschlussfaehig` nimmt `einberufen` als Eingabe auf (notwendige Bedingung); Beispiel `bnw_nicht_einberufen`. |
| LWOG § 2 Abs 4 (Salinen, Falleck): Ausnahme von der Staatsbürgerschaft übersehen | 1 | Neue Tatsache-Eingabe `ausnahmeAbs4`; ohne Staatsbürgerschaft und ohne Ausnahme `nein`, mit Ausnahme bleibt es offen (Beispiel `wach_ausnahme_abs4_kein_nein`); die übrigen Voraussetzungen des Abs 4 bleiben ungeprüft und stehen unter „Nicht modelliert“. |
| LWOG § 1 (Landeswacheorgan) bei Berg- und Naturwacht | 2 | In den Annahmen der BNWV benannt; offen gelassen. |
| Stichtag-Aussage „offen vor dem Stichtag“ stimmt für zwei Funktionen nicht | 2 | Geltungsbeginn präzisiert: `untersagungMoeglich` und `beschlussfaehig` prüfen keinen Stichtag. |
| Stmk § 7 lit c: „oder bekannt werden“ fehlte | 2 | Docstring von `verlust`: `umstandEingetreten` umfasst den Fall, dass der Umstand bekannt wird. |
| Stmk § 9 Abs 2: „durch Zeitablauf erledigt“ nicht belegt | 2 | Umformuliert: Stichtag vor dem Geltungsbeginn, kein Rechenschritt. |
| Ausgänge ohne Beispiel (Verlust durch Ausscheiden und durch Rücknahme, Einberufung, Ausnahme) | 2 | Beispiele `stmk_verlust_ausscheiden`, `stmk_verlust_umstand`, `bnw_nicht_einberufen`, `wach_ausnahme_abs4_kein_nein` ergänzt. |
| Zwei weitere Fragen ungenau | 2 | Nur die Frage zur Staatsbürgerschaft ist neu gefasst. Die anderen beiden Stellen hat der Prüfer nicht eindeutig bezeichnet; sie bleiben offen und stehen im PR unter offenen Punkten. |
| Kernschwellen (sechs Monate, ein Monat, zwei Übertretungen, Hälfte, Tilgung) | – | Bestätigt; keine Änderung. |
| Stichtage 2002 (LWOG) und 1987 (Stmk) nicht aus dem Text prüfbar | – | Bleibt: Vorfassungen nicht gelesen; die Funktionen liefern `offen` vor dem Stichtag. |
