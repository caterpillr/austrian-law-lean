# Zweites Review: L-VBG Salzburg (Aufnahme, Dienstpflichten, Leistungsfeststellung, Zulagen), 31. 12. 2026

Klassen: 1 falsches Ergebnis, 2 Prosa gegen Satz oder fehlende Bedingung, 3 Lücke, 4 Wortlaut. Geprüft gegen den lokal
gespeicherten RIS-Text, ohne Build und ohne RIS-Abruf. Fragen und Grenztage wurden vorab aus dem Wortlaut bestimmt; die Antworten der
Beispielfragen stimmen im Ergebnis überein. Die Erledigung des ersten Reviews wurde nachgeprüft (unten).

## Klasse 1

1. `SbgLVBG.Dienstpflichten.anrechnung`: Eine Dienstprüfung einer anderen Gebietskörperschaft mit `gleichwertig = .nein` ergibt
   `.nichtAnrechenbar`. § 12 Abs 6 hat zwei Maßstäbe: Satz 1 fragt nach der gleichwertigen ‚Verwendungs- oder Besoldungsgruppe‘,
   Satz 2 lässt „bei anderen Ausbildungen oder Prüfungen“ die Anrechnung zu, „wenn damit eine gleichwertige Ausbildung
   gewährleistet ist“. Eine Prüfung für eine nicht gleichwertige Gruppe ist eine andere Prüfung und kann angerechnet werden.
   Ebenso ergibt `anrechnung false false .offen` `.nachErmessen`, obwohl die Voraussetzung des Satzes 2 offen ist.
   Vorschlag: zwei Wertungen (`gleichwertigeGruppe`, `gleichwertigeAusbildung`); ohne Ersetzung entscheidet die zweite
   (`ja` → `nachErmessen`, `nein` → `nichtAnrechenbar`, `offen` → `offen`).
2. `anrechnung`: `voraussetzungDerVerwendung` schlägt auch die Ersetzung (`anrechnung true true .ja = .nichtAnrechenbar`). Satz 3
   sagt, solche Prüfungen „können nicht angerechnet werden“; Satz 1 spricht von ‚ersetzen‘ kraft Gesetzes, nicht von Anrechnung.
   Ob Satz 3 auch Satz 1 erfasst, sagt der Text nicht. Vorschlag: bei Dienstprüfung, gleichwertiger Gruppe und Voraussetzung der
   Verwendung `offen`, mit Lesart im Kopf.
3. `Dienstpflichten.bestellungRuht`: Der Urlaub wird nicht mit dem `stichtag` verglichen.
   `bestellungRuht ⟨2027,1,1⟩ false false false false (some (⟨2027,5,1⟩, ⟨2027,9,30⟩))` ergibt `some true`; § 12c Abs 3 lässt die
   Bestellung nur „während eines Urlaubes“ ruhen. Vorschlag: zusätzlich `erster ≤ stichtag ≤ letzter`, je ein Beispiel davor und
   danach (die bisherigen Urlaubsbeispiele brauchen dann einen Stichtag im Urlaub).
4. `Aufnahme.kerninfoRechtzeitig` (und `uebrigeInfoEnde`): Für Beginn vom 1. 8. 2022 bis 7. 7. 2023 wird die Fassung LGBl. Nr. 46/2023
   angewandt. `kerninfoRechtzeitig ⟨2027,1,1⟩ ⟨2022,9,1⟩ ⟨2022,9,20⟩` ergibt `some .nein`, § 9 gilt in der gelesenen Fassung aber
   erst seit 8. 7. 2023 (§ 87 Abs 25); die frühere Fassung ist nicht gelesen. Vorschlag: auch `ersterArbeitstag` bzw. `dienstBeginn`
   ab 8. 7. 2023 verlangen, sonst `none`; Kopf anpassen.
5. `Aufnahme.kerninfoRechtzeitig`: `spaet` rechnet mit `verschiebe argKalender false`, also den Karfreitag nie als freien Tag.
   Erster Arbeitstag 19. 3. 2027: siebter Tag 25. 3., Gegenlesart 26. 3. (Karfreitag, Ende dann allenfalls 30. 3.). Das Modell sagt
   für den 29. und 30. 3. `nein`, obwohl `uebrigeInfoEnde` über `monatsfrist` den Karfreitag als offen führt. Vorschlag:
   `verschiebe argKalender true (ende + 1)`, Beispiel mit 30. 3. 2027 = `offen`, 31. 3. = `nein`.

## Klasse 2

6. `SbgLVBG.Zulagen`, Befund ‚Die Zulagen gibt es nur für alte Dienstverhältnisse‘, Satz `sbgZu_neu_keine_zulage`: Bewiesen ist
   nur `none` (nicht gerechnet) für drei Funktionen. Der Kopf sagt selbst, ob für später Aufgenommene im Schema kp etwas anderes
   gilt, sei nicht geprüft; § 41c gilt nur, „soweit im Folgenden nicht anderes bestimmt wird“. Vorschlag: Befund ‚Die §§ 56 und 56a
   rechnet das Modell nur für Dienstverhältnisse von vor 2016 ohne Erklärung nach § 44 LB-GG‘; Satz in
   `sbgZu_neu_nicht_gerechnet` umbenennen (auch in Modultabelle und `UEBERSICHT`-Verweisen).
7. `Zulagen.hoeherePflegedienstzulage`: § 56 Abs 4 gilt für den gehobenen Gesundheits- und Krankenpflegedienst; die Eingabe fehlt,
   jede andere Verwendung erhält `some false` (niedrigere Zulage). Vorschlag: Eingabe `gehobenePflege`, sonst `none`.
8. `Zulagen.leitungsZulage`, `sonderkindergartenZulage`: § 56a gilt für ‚Vertragsbediensteten des Entlohnungsschemas kp‘, Abs 2 für
   ‚die Tätigkeit als Sonderkindergartenpädagogin‘. Beides fehlt; `sonderkindergartenZulage altVertrag ⟨2027,1,1⟩` ergibt für
   jedes alte Dienstverhältnis 332,40 €. Vorschlag: Eingaben `schemaKp` und (Abs 2) `taetigAlsSonderpaedagogik`, sonst `none`.
9. `Zulagen.zulageBetrag`: Die Voraussetzungen des Abs 3a (Arzt, SALK, keine Führungskraft, kein Stellvertreter) stehen nur in
   `spitalsaerztezulage`; `zulageBetrag` gibt auch ohne sie einen Betrag. Zudem sind unmögliche Eingaben möglich
   (`.sekundararzt` oder `.inAusbildungFacharzt` mit `facharzt = true` erhöht den Betrag). Vorschlag: `zulageBetrag` an
   `spitalsaerztezulage = some true` binden (oder die Annahme im Docstring nennen) und für die Kreise ohne Facharztausbildung den
   Fachärzteanteil ausschließen.

## Klasse 3

10. `Aufnahme.auslandsangaben`: § 87 Abs 26 Satz 2 (Entsendung vor dem 1. 8. 2022: nur auf Verlangen) und die Fassungsgrenzen
    fehlen; die Funktion sagt für jeden Zeitpunkt `true`. Die Erledigung 4 des ersten Reviews hat nur Abs 3 nachgezogen. Vorschlag:
    `stichtag` und Beginn der Entsendung als Eingaben, `Option Bool`.
11. `Zulagen`, Lesart ‚Teilbeschäftigte‘: `verwaltungsdienstzulage` gibt bei Teilzeit `none`, `zulageBetrag` rechnet ohne Eingabe
    den ersten Teilbetrag und den Fachärzteanteil voll. § 55 nennt nur den Teil ‚des Monatsentgelts‘; was für die Zulage gilt,
    sagt das Modul nicht. Vorschlag: Lesart ergänzen (`zulageBetrag` nur für Vollbeschäftigte) oder Eingabe wie bei Abs 3.

## Klasse 4

12. `Fragen.SbgVertragsbediensteteDienst`, Antwort zur Telearbeit: ‚Telearbeit kann … vereinbart werden, auch wenn alle Bedingungen
    erfüllt sind‘ ergibt keinen Sinn. Vorschlag: ‚Nein. Auch wenn alle Bedingungen erfüllt sind, gibt es keinen Anspruch;
    Telearbeit kann nur vereinbart werden.‘
13. `Aufnahme`, erster Befund: ‚Mit 15 ist … kein Ermessen nach unten mehr‘. Gemeint ist: ‚Unter 15 und ohne erfüllte Schulpflicht
    kann in den Entlohnungsgruppen e, d, p 5 und p 4 nicht abgesehen werden.‘
14. `Dienstpflichten`, ‚Nicht modelliert‘: § 12 Abs 6 letzter Satz (anderer Nachweis bei körperlicher Behinderung) fehlt.

## Erledigung des ersten Reviews

Nachgeprüft: 1 bis 3, 6 bis 11, 13, 15 bis 19 sind im Code umgesetzt. Zu 4: nur für § 9 Abs 3, nicht für Abs 4 (Fund 10). Zu 5:
Der Ausgang `offen` ist da, der Fall `.nein` bleibt falsch (Fund 1). Zu 12: Die Eingabe `arzt` steht nur in `spitalsaerztezulage`
(Fund 9). Zu 14: nur im Kopf genannt, innerhalb der Fassung ohne Wirkung.

Erneut gelesen (im Prüfblatt ‚keine Wirkung‘): §§ 9a, 9b, 11, 12a, 42, 63a; daraus kein weiterer Fund.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Zwei Wertungen `gleichwertigeGruppe` und `gleichwertigeAusbildung`; ohne Ersetzung entscheidet die zweite. |
| 2 | Voraussetzung der Verwendung und Dienstprüfung mit (möglicher) gleichwertiger Gruppe: `offen`, im Docstring genannt. |
| 3 | Ruhen wegen Urlaubs nur, wenn der Stichtag im Urlaub liegt; Beispiele davor und danach. |
| 4 | Beginn vor dem 8. 7. 2023 ergibt `none`; Kopf ergänzt. |
| 5 | Karfreitag bei der Verschiebung berücksichtigt; Beispiele 30. 3. 2027 `offen`, 31. 3. `nein`. |
| 6 | Befund neu formuliert; Satz heißt `sbgZu_neu_nicht_gerechnet`. |
| 7 | Eingabe `gehobenePflege`, sonst `none`. |
| 8 | Eingaben `schemaKp` (Abs 1) und `taetigAlsSonderpaedagogik` (Abs 2). Das Schema kp wird bei Abs 2 nicht verlangt, weil Abs 2 es nicht nennt. |
| 9 | `zulageBetrag` verlangt `spitalsaerztezulage = some true`; unmögliche Angaben zu `facharzt` ergeben `none`. |
| 10 | `auslandsangaben` mit Stichtag und Beginn der Entsendung, `Option Bool`. |
| 11 | `zulageBetrag` nur für Vollbeschäftigte (Eingabe), in der Lesart genannt. |
| 12 | Antwort neu formuliert. |
| 13 | Befund neu formuliert. |
| 14 | Unter „Nicht modelliert“ ergänzt. |
