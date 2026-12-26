# Semantische Prüfung: FSVG, Pensionsfonds der Ziviltechniker und Übergangsrecht

Geprüft wurden Definitionen, Sätze, Docstrings und Fragen gegen die zwischengespeicherten RIS-Texte der §§ 4, 12, 16 bis 18,
20c bis 20f, 25, 27 und 33 FSVG in:

* `AustrianLawLean/FSVG/Einbeziehung.lean`
* `AustrianLawLean/FSVG/Pensionsfonds.lean`
* `AustrianLawLean/Fragen/FSVGPensionsfonds.lean`
* die geänderten Kopfzeilen in `AustrianLawLean/FSVG/Beitrag.lean` und `AustrianLawLean/FSVG/Pflichtversicherung.lean`

Nicht nachgeprüft: die Angaben zu den Judikatur-Abfragen. Kein Build.

## Klasse 1: Verdrehte Ungleichungen oder Rundung

Keine Funde.

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 `Einbeziehung.antragVorlaeufigRechtzeitig`: „offen“ auch an Werktagen

Die Funktion gibt bei jedem Stichtag vor dem Jahresende für die vier folgenden Tage `offen`, ohne zu prüfen, ob der
Stichtag ein freier Tag ist. Der Satz `antrag_vorlaeufig_grenzen` beweist `offen` für den 2. Juni 2015 bei Stichtag
1. Juni 2015. Der 1. Juni 2015 war ein Montag, eine Verschiebung kommt nicht in Betracht; § 33 Abs 5 sagt „spätestens aber
bis zum Stichtag“, der Antrag ist verspätet. Der Docstring des Satzes spricht vom 1. Juni 2014 (Sonntag), gerechnet wird
2015.

**Vorschlag:** Das Ende wie in `meldeEnde` mit Kalender und Regel rechnen (rechnerisch der Stichtag, spätestens der
verschobene Tag, über einen Kalender für alle Jahre wie `argKalender`); Beispiele mit 1. Juni 2014 (`offen` am 2. Juni) und
1. Juni 2015 (`nein` am 2. Juni).

### 2.2 `Einbeziehung.bemessungsbetrag`: der Parameter ist nicht die Zeit, die eingekauft wird

Der Docstring sagt „`none` für Zeiten vor dem 1. Jänner 2002“, der Kopf spricht von Beitragszeiten nach § 20. Eingekaufte
Zeiten liegen regelmäßig weit vor 2002; die Grenze betrifft die Fassung des § 12 (Inkrafttreten nach § 28), nicht die Lage
der Zeit. Wer als `tag` die eingekaufte Zeit übergibt, erhält zu Unrecht keine Antwort.

**Vorschlag:** `tag` als Anwendungstag (Stichtag der Bemessung) benennen und den Docstring entsprechend fassen.

## Klasse 3: Überzogene Behauptungen, fehlende Voraussetzungen

### 3.1 § 12: Voraussetzung „Bei Anwendung des § 127c GSVG“ fehlt

§ 12 Abs 1 beginnt mit „Bei Anwendung des § 127c GSVG“. Weder `bemessungsbetrag` und `bemessungHerabgesetzt` noch Docstring,
Kopf, Annahmen oder die Frage `frage_herabgesetzt` nennen das; die Frage fragt allgemein, was „für die Pension“ zählt.

**Vorschlag:** Die Voraussetzung in Docstrings, Kopf und Frage nennen (oder als Eingabe führen).

### 3.2 `Fragen.frage_kuendigung`: „Ja“ ohne die Voraussetzungen des § 18

Die Frage nennt nur „pflichtversichert“. § 18 Abs 1 verlangt die Einbeziehung in die Kranken- bzw. Unfallversicherung und
einen beim Eintritt bestehenden Vertrag dieser Art. Wer nur in die Pensionsversicherung einbezogen ist (§ 2 Abs 1,
Ziviltechniker), hat das Recht nicht. Der Satz prüft allein die Frist.

**Vorschlag:** Frage auf die Einbeziehung in die Kranken- oder Unfallversicherung mit entsprechendem Vertrag
einschränken und die Antwort mit `kuendigungsrecht` verbinden.

### 3.3 `Einbeziehung.antragVorlaeufigRechtzeitig`: Personenkreis nicht genannt

§ 33 Abs 5 gilt nur für Versicherte, die nach § 2 Abs 1 Z 3 mit 1. Jänner 2013 einbezogen wurden. Docstring und Signatur
sagen das nicht; das Ergebnis `ja` wirkt für jede Person.

**Vorschlag:** Im Docstring als Annahme nennen.

### 3.4 `Fragen.frage_zeiten`: festes „Nein“

§ 33 Abs 3 nimmt die Bezieher ausschließlich einer Alterspension nach § 20c nur von der dort angeordneten Geltung als
Beitragszeit aus. `zeitGilt` gibt dafür richtig `keineNachAbs3`; die Antwort sagt dagegen ohne Einschränkung, die Zeiten
zählten nicht für die Wartezeit. Ob sie aus anderem Grund zählen, sagt Abs 3 nicht.

**Vorschlag:** „Nicht nach § 33 Abs 3 FSVG“.

## Klasse 4: Kleinere Unschärfen

1. `Einbeziehung.pvMitUebergang`: Die Tatsache `befreit25Abs3 : Bool := false` hat eine stille Voreinstellung. Vorschlag:
   Pflichtparameter.
2. `Einbeziehung.praemien_nie_erstattet`: Beweis durch `rfl`, im Docstring nicht als bloße Entfaltung ausgewiesen, steht
   aber als Schlüsselsatz in Modultabelle und Befunden. Vorschlag: ausweisen und in der Modultabelle ersetzen.
3. `Pensionsfonds.bu`: anders als `alterspension` ohne Stichtag, gibt also auch für einen Leistungsfall vor dem 1. Februar
   2014 `ja`, obwohl § 20d erst ab diesem Tag gilt. Vorschlag: Stichtag ergänzen oder im Docstring als Annahme nennen.
4. Kopf von `Einbeziehung.lean`, „Geltungsbeginn“: Die früheren Schillingbeträge des § 12 (13 450 und 9 415) stehen in
   keinem der angegebenen Texte. Vorschlag: mit Fundstelle belegen oder streichen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 | `antragVorlaeufigRechtzeitig` rechnet das Ende mit dem Stichtag und, wenn dieser ein freier Tag ist, bis zum nach § 33 Abs 2 AVG verschobenen Tag `offen` (Lesart). Geändertes Ergebnis: am Tag nach einem Werktags-Stichtag jetzt `nein`. Beispiele 1. Juni 2014 (Sonntag) und 1. Juni 2015 (Montag). |
| 2.2 | Docstring: `tag` ist der Tag der Anwendung, nicht die eingekaufte Zeit. |
| 3.1 | „Bei Anwendung des § 127c GSVG“ als Annahme in Kopf, Docstrings und Frage. |
| 3.2 | Frage auf die Einbeziehung in die Krankenversicherung mit bestehendem Vertrag eingeschränkt, Satz prüft auch `kuendigungsrecht`. |
| 3.3 | Personenkreis des § 33 Abs 5 als Annahme in Docstring und Kopf. |
| 3.4 | Antwort: nicht nach § 33 Abs 3; anderes sagt Abs 3 nicht. |
| 4.1 | `befreit25Abs3` ist Pflichtparameter. |
| 4.2 | `praemien_nie_erstattet` als Entfaltung ausgewiesen, aus Modultabelle und Befunden entfernt. |
| 4.3 | `bu` hat einen Stichtag und gibt vor dem 1. Februar 2014 `none`. |
| 4.4 | Schillingbeträge ohne Beleg gestrichen. |

## Schlussdurchsicht

* `frage_kuendigung`: Die Antwort nennt jetzt, dass § 18 im Übergangsrecht steht und offen ist, ob er für jede spätere Einbeziehung gilt;
  das Beispiel betrifft die Unfallversicherung einer Ärztin, weil § 2 selbst keine Krankenversicherung begründet.
