# Zweites Review: Salzburger Gemeinde-VBG 2001, Pflichten, Mehrdienst, Zulagen, Wohnung

## Was geprüft wurde

`AustrianLawLean/SbgGVBG/Pflichten.lean`, `Mehrdienst.lean`, `Zulagen.lean`, `Wohnung.lean` und
`AustrianLawLean/Fragen/GemeindedienstSbgPflichten.lean`, gegen die gespeicherten Normtexte (ohne neue RIS-Abfrage). Zuerst
Gesetzestext und Signaturen mit eigenen Antworten und Grenztagen (dabei waren die Antworten der Fragen schon sichtbar), dann
der Vergleich. Besonders geprüft: die Erledigung der 23 Funde des ersten Reviews. Die Wortlaut-Zitate „…“ in den Köpfen der
vier Module wurden maschinell gesucht und gefunden. Die Gegenbeispiele zu den Funden 1 bis 3 sind mit `#eval` nachgerechnet.
Das Gate wurde nicht ausgeführt.

## Klasse 1: falsches Ergebnis

**1. § 30 Abs 6: Der Freizeitausgleich 1 : 1 fehlt.** `Mehrdienst.freizeitMinuten`, `keinMehrdienst`.
Der Schlusssatz des Abs 6 (nach Z 3, also für Z 1 bis 3) lautet: „Diese Zeiten sind, soweit dies nicht bereits erfolgt ist,
ausschließlich im Verhältnis 1 : 1 in Freizeit auszugleichen.“ Diese Rechtsfolge steht weder im Code noch unter ‚Nicht
modelliert‘, obwohl `keinMehrdienst` den Absatz mit `@key` beansprucht. Eine Dienstleistung auf eigenen Wunsch hat keine
passende `Art`: als `.ueberstunde` ergibt eine Stunde `some 90` (richtig 60), an einem Sonntag `some 0`.
Vorschlag: eigene `Art` für Zeiten nach Abs 6 mit `some minuten`, unabhängig von Sonntag, `mitGeld` und `abgegolten` (Empfänge
nach § 92 Abs 7 bleiben bei 0); Beispiel und Docstring ergänzen.

**2. § 34 Abs 3: Untersuchung ohne Wunsch und ohne Nachtarbeit.** `Mehrdienst.untersuchungAbstandEingehalten`.
Untersucht wird „auf deren eigenen Wunsch“, und nur Nachtarbeiterinnen und Nachtarbeiter. Beides ist keine Eingabe.
`untersuchungAbstandEingehalten .ja ⟨2027,5,1⟩ ⟨2031,5,1⟩ = some false`, auch für eine Tagesbedienstete oder jemanden, der
keine Untersuchung wünscht. Vorschlag: Eingaben `nacht` und `gewuenscht`, sonst `none`.

## Klasse 2: unvollständig oder ungenau

**3. § 35, Erledigung von Fund 1 unvollständig.** `Mehrdienst.teilungZulaessig`, `anwendbar`,
`untersuchungAbstandEingehalten`.
`teilungZulaessig` hat keine Eingabe `gilt`: Für eine Amtsleitung ergibt `[10,10,10] .nein .nein` den Wert `.nein`, obwohl
§ 32 nicht gilt. `anwendbar` schließt die Amtsleitung immer aus und passt daher nicht zu § 34 Abs 3 (§ 35 Abs 1 nennt nur
§ 34 Abs 1 und 2): `untersuchungAbstandEingehalten (anwendbar true false .nein) …` gibt `none`.
Vorschlag: `gilt` auch bei der Teilung; `anwendbar false betrieb entgegen` für Abs 3 im Docstring nennen oder eigene Funktion,
mit Beispiel für die Amtsleitung.

## Klasse 3: Kleinigkeiten

**4. Kopf von `Mehrdienst.lean` ohne § 35.** Die §§ 32 und 34 stehen ohne die Ausnahmen da; § 35 (`LSB40013213`) fehlt im
Kopf, in der Zeile ‚Fassung‘ und als `@key` an `anwendbar`. Ebenso fehlen dort § 70 Abs 4, § 92 Abs 7 und § 130 Abs 19, auf
denen Ergebnisse beruhen. `pauseMinuten` rechnet ab 2002 mit der Fassung des § 35 von 2012.

**5. Still ausgelassene Sätze unter `@key`.** § 30 Abs 2 Satz 1 (außerhalb der Nachtzeit zuerst ausgleichen) und § 32 Abs 2
Satz 1 („Ruhepausen zählen nicht zur Dienstzeit“) sind weder modelliert noch als ausgelassen genannt. Vorschlag: unter
‚Nicht modelliert‘ aufnehmen.

**6. `Pflichten.giltAlsUnbefristet`.** § 16a Abs 1 Satz 2 spricht von der „Leitungsfunktion“; die Funktion gibt auch für eine
Führungsfunktion `true` und hat keine Eingabe, dass die Befristung abgelaufen ist. Der Docstring nennt nur das erste.
Vorschlag: ‚nach Ablauf‘ als Annahme und die Gleichsetzung von Führungs- und Leitungsfunktion als Lesart in den Kopf.

**7. `Zulagen.spaet_nie_vor_meldung`.** Name und Befund ‚Kein Rückwirken‘ sagen mehr als der Beweis (Tage 1 bis 28 im Jahr
2027). Vorschlag: allgemein beweisen oder ‚2027‘ in Name und Befundtitel.

**8. Schlüsselsätze, die nur eine Definition entfalten.** `sonntag_nie_freizeit`, `alte_stunden`, `drei_befristungen_nie`,
`ende_ohne_pension_zwingend` stehen in Modultabelle bzw. Befunden, ohne im Docstring so gekennzeichnet zu sein.

**9. `Wohnung.indexZuBeruecksichtigen`, `neuerBetrag`.** Der Docstring sagt ‚Beträge ungerundet‘, `alt : Nat` kann aber nur
volle Cent aufnehmen. § 110 Abs 4 verlangt den bisher maßgebenden Betrag ohne Rundung. Vorschlag: Annahme nennen.

## Erledigung des ersten Reviews

Fund 1 unvollständig (oben 3), Fund 7 nur in `gleichgehalten`, nicht bei der Abgeltung (oben 1), Fund 10 bei Satz 2 nur
teilweise (oben 6), Fund 20 ohne den Hinweis auf § 35 (oben 4). Die übrigen Erledigungen sind im Code vorhanden und gegen den
Text richtig. Zu § 110 Abs 3: Der Satz über den niedrigeren Prozentsatz steht im RIS-Text innerhalb der Z 2 (Dienstwohnungen);
`prozentsatz` ist insoweit richtig. § 130 Abs 19 (31. Dezember 2024 für Leistungen vor 2021) stimmt.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: `Art.abs6`, 1 : 1 auch an Sonn- und Feiertagen und trotz Verwendungszulage (als Lesart genannt), Empfänge bleiben bei 0. |
| 2 | Behoben: Eingaben `nacht` und `gewuenscht`, sonst `none`. |
| 3 | Behoben: `teilungZulaessig` mit `gilt`; Abs 3 mit `anwendbar false betrieb entgegen` dokumentiert, Beispiel für die Amtsleitung. |
| 4 | § 35 (`LSB40013213`), § 70 Abs 4, § 92 Abs 7 und § 130 Abs 19 im Kopf genannt; `pauseMinuten` rechnet erst ab 2012. Kein eigener `@key` für § 35: Er ist nur als Vorfrage (`anwendbar`) abgebildet, die Fallgruppen des Abs 2 sind eine Wertung. |
| 5 | Behoben: § 30 Abs 2 Satz 1 und § 32 Abs 2 Satz 1 unter ‚Nicht modelliert‘. |
| 6 | Behoben: Annahme ‚Befristung abgelaufen‘ und Lesart zur Führungsfunktion im Kopf und Docstring. |
| 7 | Behoben: `spaet_nie_vor_meldung` allgemein bewiesen. |
| 8 | Behoben: als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen; neu `erstreckung_nie_kuerzer`. |
| 9 | Behoben: Annahme im Docstring. |
