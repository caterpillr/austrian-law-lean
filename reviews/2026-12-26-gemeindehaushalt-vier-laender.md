# Review: Gemeindehaushalt in NÖ, OÖ, Steiermark und Burgenland

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft am 26. Dezember 2026: zuerst blind gegen die Gesetzestexte (Fragen, Signaturen, Grenztage), dann der Diff. Nichts gebaut; Aussagen über das Modell sind aus dem Code gelesen.

**Urteil: nicht reif.** Drei Eingaben führen zu falschen Antworten (K1). Die elf Antworten in `Fragen/Gemeindehaushalt.lean` und die nachgerechneten Grenztage (Entwurf und Vorlage NÖ 2027, Abschlüsse, Fiktion ab 1. Februar 2027) stimmen mit der Blindrechnung überein.

## Klasse 1: falsche Antwort

**1. NÖ-Fiktion trotz angeforderter Unterlagen.** `NOeGO.Haushalt.alsErteilt` kennt nur `gehoer` (Parteiengehör ohne Anforderung). § 90 Abs 7: „Fordert die Landesregierung im Rahmen des Parteiengehörs Unterlagen an, gilt die Genehmigung als erteilt, wenn die Landesregierung nicht innerhalb von drei Monaten ab Einlangen der Stellungnahme“ entscheidet; fehlen Unterlagen, läuft die Frist erst ab deren Einlangen.
Eingabe: Antrag 1. 2. 2027, im April Unterlagen angefordert, am 4. 5. noch keine Stellungnahme: `alsErteilt … false false` gibt `ja`, richtig ist keine Fiktion. ‚Nicht modelliert‘ im Dateikopf schützt den Aufrufer nicht.
Vorschlag: eigene Eingabe für die Anforderung, dann `offen` oder Frist ab Stellungnahme.

**2. Burgenland: Entwurf im alten Jahr ist `offen`.** `entwurfAnAufsicht` rechnet `binnenTagen ⟨jahr, 1, 1⟩ tag 30`; eine Handlung vor dem 1. Jänner gibt dort `offen`. § 68 Abs 4: „bis spätestens 31. Jänner des Haushaltsjahres“, also ohne Anfangstag.
Eingabe: `entwurfAnAufsicht 2027 ⟨2026, 12, 20⟩ ⟨2027, 1, 1⟩` gibt `some .offen`, richtig `ja`.

**3. Steiermark: Ein-Prozent-Grenze nur an den Aufwendungen.** `nachtragPflichtAbs2` nimmt `gesamt` als ‚Gesamtaufwendungen‘. § 78 Abs 2 Z 2: „im Verhältnis zu den Gesamtaufwendungen oder Gesamtauszahlungen wesentlichen Umfang (mehr als ein Prozent)“.
Eingabe: Aufwendungen 10 Mio., Auszahlungen 8 Mio., zusätzliche Auszahlung 90 000 Euro: mit `gesamt` = Aufwendungen `nein`, gemessen an den Auszahlungen (1,125 %) Pflicht.
Vorschlag: beide Bezugsgrößen als Eingabe (bei abweichendem Ergebnis `ja` oder `offen`, als Lesart benannt).

## Klasse 2: zu weite Aussage

**4. Fremdwährung wird als zulässig bejaht.** `kassenkreditZulaessig` (NÖ, Burgenland) und `kassenstaerkerZulaessig` (Steiermark) haben keine Währungseingabe. NÖ § 69d Abs 2: „Fremdwährungsfinanzierungen sind unzulässig.“ Stmk § 81a Abs 1: Finanzgeschäfte mit Fremdwährungsrisiko „dürfen nicht eingegangen werden“. Bgld § 61 Abs 4 letzter Satz ebenso.
Eingabe: Kassenkredit in Franken innerhalb der Grenze: `ja` bzw. `true`, richtig unzulässig. Das Prüfblatt führt NÖ §§ 69 bis 69e als ohne Wirkung und nennt Bgld § 61 nicht. Vorschlag: Eingabe wie in OÖ (`euro`), ebenso Darlehen im Kopf nennen.

**5. ‚Darlehen an andere sind nie frei‘.** `StmkGO.Haushalt.gewaehrung_nie_frei` samt Befund und Docstring (‚nie genehmigungsfrei, so klein es ist‘). § 90 Abs 6 Z 3: „die Gewährung von Gehaltsvorschüssen für Gemeindebedienstete“ bedarf jedenfalls keiner Genehmigung. Vorschlag: Ausnahme im Befund und am Konstruktor `darlehensGewaehrung` nennen.

## Klasse 3 und 4

6. `BgldGO.Haushalt.weiteresDarlehen`: ‚`ja` heißt nur: Die Fünfjahresgrenze steht nicht entgegen‘ gilt nur, wenn nach dem ersten noch kein weiteres Darlehen aufgenommen wurde. Ob ‚ab erstmaliger Darlehensaufnahme‘ nach fünf Jahren neu läuft, ist als Lesart zu nennen (Darlehen April 2031 und Mai 2031).
7. `Geschaeft.beteiligung`: Anteil in ganzen Prozent; 20,5 % lässt sich nicht angeben, abgerundet wäre es frei (§ 90 Abs 2 Z 5 „bis zu 20 Prozent“).
8. `OoeGO`-Kopf: § 79 Abs 2 Z 2 umfasst auch den Ausgleich eines investiven Einzelvorhabens; `ausgleichVerloren` nennt ihn nicht. Immobilienleasing (§ 106 Abs 1 Z 3) steht in der Quellenliste, hat aber keine Funktion und fehlt unter ‚Nicht modelliert‘.
9. NÖ `vorlageRechtzeitig` und `abschlussAnGemeinderat` antworten `nein`, ohne die Ausnahme der §§ 73 Abs 6 und 83 Abs 6 (außergewöhnliche Verhältnisse) im Docstring zu nennen.
10. `verkaufBefreit`, `noetig`, `auflageReicht`, `nachtragZeitig` haben keinen Stichtag, obwohl die Köpfe für frühere Stichtage `none` ankündigen. `befreit_nie` beweist nur `≠ some .ja`.
11. Integration offen: `AustrianLawLean.lean`, `site/module.md`, `stand/`, `PLAN.md`, `site/befunde.md` sind nicht im Diff. Zum ‚mutmaßlichen Fehler‘ NÖ § 126 Abs 6 fehlen Seite unter `site/fehler/` und Issue (AGENTS.md 4, Punkt 8a).

## Ohne Befund

- NÖ § 79 ab 2027: `offen` ist vertretbar; das RIS führt für den 2. Jänner 2027 beide Fassungen (selbst abgefragt).
- OÖ §§ 84 Abs 3/4 und 106 Abs 1 Z 1: Grenzen und Lesarten nachvollziehbar. Stmk § 90 Abs 2: Antrag auch bei Freiheit ist richtig beschrieben.
- OGH 5 Ob 20/20g trägt die Aussage zur Schätztoleranz (Text im Arbeitsordner gelesen).
- Stichproben Prüfblatt: NÖ § 87 Abs 2, Stmk § 71b, Bgld § 81 ändern die Antworten nicht. Judikaturabfragen wiederholt: OÖ § 106 VwGH 2, NÖ § 90 VfGH 1, Stmk § 90 VwGH 0, wie angegeben.

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | Behoben: `alsErteilt` nimmt `Gehoer` (keines, ohne Unterlagen, Unterlagen angefordert mit Fristbeginn); Satz `ohne_stellungnahme_keine_fiktion`. |
| 2 | Behoben: eine Vorlage vor dem 1. Jänner gibt `ja`; Beispiel ergänzt. |
| 3 | Behoben: `nachtragPflichtAbs2` nimmt Aufwendungen und Auszahlungen; über 1 % nur bei einer Größe gibt `offen`. |
| 4 | Behoben: Eingabe zur Fremdwährung in `kassenkreditZulaessig` (NÖ, Burgenland) und `kassenstaerkerZulaessig` (Steiermark), Normtext in den Köpfen. NÖ vor dem 27. Jänner 2026 `offen` (ältere Fassung nicht gelesen). Die Genehmigungsfunktionen prüfen das Verbot nicht (Kopf). |
| 5 | Behoben: Konstruktor, Docstring und Befund nennen die Gehaltsvorschüsse (§ 90 Abs 6 Z 3). |
| 6 | Voraussetzung im Docstring, Lesart zum Neubeginn der Frist im Kopf. |
| 7 | Behoben: Anteil in Hundertstelprozent. |
| 8 | Behoben: investives Einzelvorhaben und Immobilienleasing im Kopf. |
| 9 | Behoben: Ausnahme der §§ 73 Abs 6 und 83 Abs 6 im Kopf. |
| 10 | `verkaufBefreit` hat einen Stichtag; `noetig`, `auflageReicht`, `nachtragZeitig` sind als Rechenhilfen ohne Stichtag bezeichnet; Docstring von `befreit_nie` angepasst. |
| 11 | Integration folgt in einem eigenen Schritt. Der Widerspruch zu NÖ § 126 Abs 6 steht im Modulkopf; Seite und Issue bleiben dem Maintainer überlassen. |
