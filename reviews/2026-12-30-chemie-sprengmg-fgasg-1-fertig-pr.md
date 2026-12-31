# Semantische Gegenprüfung: Sprengmittelgesetz 2010 und F-Gase-Gesetz 2009 (30. 12. 2026)

Geprüft: `AustrianLawLean/SprengmG/Besitz.lean`, `AustrianLawLean/FGasG/Strafen.lean`, `AustrianLawLean/Fragen/ChemieGefahrgut.lean`.
Vorgehen: zuerst Normtext, Fragen und Signaturen, eigene Antworten und Grenztage; dann Vergleich mit den Funktionen.
Ohne Keine-Rechtsauskunft-Anspruch; nur im Text nachgeprüfte Punkte.

## Klasse 1: falsches Ergebnis

### 1.1 `verkaufsverbot`: Verbot vor dem Verbotsdatum

`FGasG/Strafen.lean`, `Erzeugnis.inVerbotsliste` und `verkaufsverbot`. Die Eingaben haben kein Verbotsdatum und keine Wertung
„Verbotsdatum erreicht“. Der Docstring sagt „deren Verbot an einem festgelegten Datum wirksam ist“; das verlangt nicht, dass der Tag
schon da ist. Anhang III der Verordnung (EU) Nr. 517/2014 (CELLAR, CELEX 32014R0517) enthält Daten nach dem Beginn des § 6b
(23. 12. 2020): Nr. 11 zweiter Fall und Nr. 13 ab 1. 1. 2022, Nr. 16 (andere Schäume) ab 1. 1. 2023, Nr. 15 ab 1. 1. 2025.

Gegenbeispiel: Mono-Splitklimagerät nach Nr. 15, Verkauf am 1. 3. 2021, `inVerbotsliste = .ja` (es steht in der Liste),
`nachweis = .nein`. Ergebnis `.verboten`. Am 1. 3. 2021 galt für dieses Gerät noch kein Verbot (Art 11 Abs 1: „ab dem in diesem
Anhang angegebenen Zeitpunkt“); § 6b verlangt den Nachweis des Inverkehrbringens vor einem Datum, das noch nicht erreicht ist.

Behebung: Feld `verbotsdatum : Datum` (oder `datumErreicht : Wertung`), Verbot nur, wenn `tag` das Datum erreicht; Grenztage
31. 12. 2024 und 1. 1. 2025 als Beispiele.

### 1.2 `strafrahmen`: fortgeltende Artikel der Verordnung 517/2014 übersehen

`FGasG/Strafen.lean`, `strafrahmen`, `Verstoss.neueVoErfasst` und Kopf „Die aufgehobene EU-Verordnung“. Ab dem 11. 3. 2024 steht ein
Rahmen nur fest, wenn die Tat „über Art 37 Abs 5“ erfasst wird. Art 37 Abs 2 und 3 der Verordnung (EU) 2024/573 lassen aber die
alte Verordnung selbst weitergelten: Art 12 (Kennzeichnung) bis 31. 12. 2024, Art 14 Abs 2 und Art 19 (Bericht) für den
Berichtszeitraum 2023. Diese Taten (§ 7 Abs 1 Z 1 lit j, k, n) brauchen Abs 5 nicht.

Gegenbeispiel: Inverkehrbringen ohne die Kennzeichnung nach Art 12 am 1. 6. 2024. Wahrheitsgemäß ist die Tat nicht über Art 37
Abs 5 erfasst (`neueVoErfasst = .nein`), das Modell sagt `keinTatbestand`, also ein sicheres „Nein“. Nach dem Text gilt Art 12
der Verordnung 517/2014 an diesem Tag weiter, § 7 Abs 1 Z 1 lit j ist unmittelbar anwendbar.

Behebung: die Fortgeltung nach Art 37 Abs 2 und 3 als eigene Eingabe (oder die Beschreibung von `neueVoErfasst` so fassen, dass
`ja` auch diese Fälle einschließt, und Kopf und Docstring entsprechend ändern), mit Beispiel.

## Klasse 2: irreführend oder nicht gestützt

### 2.1 `scheinVorhanden`: Höchstmenge

`SprengmG/Besitz.lean`, `GerichtsTat.scheinVorhanden`. Nach § 24 Abs 3 (und § 25 Abs 2) legt der Schein die Höchstmenge fest, die
jemand besitzen darf. Wer mit einem Schein mehr besitzt, hat insoweit keine Bewilligung, oder das ist jedenfalls zu prüfen. Die
Eingabe fragt nur, ob „für den Besitz ein Sprengmittelschein“ vorliegt. Beispiel: Schein über 50 kg, Besitz von 500 kg, Eingabe
`.ja`: `gerichtlich = .keinTatbestand` und `frage`-artig ein sicheres „Nein“; „Höchstmenge nicht modelliert“ sagt nicht, dass dieses
Ergebnis davon abhängt. Vorschlag: Docstring „ein Schein, der den Besitz dieser Sprengmittel nach Art und Menge deckt; ob eine
Überschreitung Besitz ohne Bewilligung ist, ist `.offen`“, und so auch im Befund. Dabei auch sagen, dass die Befristung nach
§ 24 Abs 3 nur den Erwerb betrifft (ein dafür abgelaufener Schein beendet nach dem Wortlaut nicht schon den Besitz).

### 2.2 `verkaufsverbot`: Ausnahmen des Art 11 nicht genannt

Art 11 Abs 1 bis 3 der Verordnung 517/2014 nimmt Militärausrüstung, Einrichtungen nach den Ökodesign-Anforderungen und von der
Kommission genehmigte Ausnahmen vom Verbot aus. Weder die Eingabe `inVerbotsliste` noch „Nicht modelliert“ sagt das. Ein
ausgenommenes Erzeugnis, das „im Anhang steht“, gibt `.verboten`. Vorschlag: in den Docstring („`.nein`, wenn eine Ausnahme nach
Art 11 greift“) oder eigene Wertung.

## Klasse 3: kleiner

* `befristungEingehalten` gibt für ein Ende vor dem Beginn (etwa Beginn 1. 1. 2026, Ende 1. 1. 2020) `.ja`; die unmögliche Eingabe
  wird nicht abgefangen.
* `verwaltung`: Bei `gericht = .straflosFreiwillig` (oder `.offen`) und `abs1Liste`, `verstossGesetz`, `verstossVerordnung` alle
  `.nein` ist das Ergebnis `.offen`; es gibt aber keinen Verstoß. Für Abs 1 allein schließt § 22 Abs 1 VStG (Tatbestand genügt) die
  Verwaltungsstrafe auch bei tätiger Reue aus; offen ist nur Abs 1a.
* `frage_freiwillige_uebergabe`: Die Antwort sagt nicht, dass die Sprengmittel verfallen (§ 43 Abs 3) und dass eine
  Verwaltungsstrafe im Modell offen bleibt.
* `frage_verkaufsverbot_ohne_nachweis`: „für das bereits ein EU-Verbot gilt“ steht nur im Text der Frage (siehe 1.1). Dass die alte
  Liste heute über Anhang IV gilt, ist eine Lesart und wird in der Antwort als Tatsache gesagt.

## Ohne Befund

* §§ 5, 24 Abs 2, 43 Abs 1 und 2, 44 Abs 1 und 1a: Tatbestände, Strafrahmen, Besitzausnahmen (§ 2 Abs 4 bis 6, § 6 Abs 6) und
  Verhältnis zu § 2 Abs 1 und 2 stimmen mit dem Text, abgesehen von oben.
* Stichtage: 1. 1. 2010 (§ 47 Abs 1), 1. 1. 2017 (§ 47 Abs 8), 1. 8. 2017 (`NOR40194107`, Beträge gleich), 23. 12. 2020,
  11. 3. 2024. Frühere Fassung § 43 (`NOR40112227`) verglichen: gleich bis auf „ordentlichen“.
* § 7 FGasG: Beträge, Untergrenze nur in Abs 1, Subsidiarität von Abs 2.
* Als „ohne Wirkung“ markierte Abschnitte nachgelesen: § 48 SprengmG (Abs 8 nur Schießmittel), §§ 41, 42 SprengmG, §§ 1 bis 6a
  FGasG; zusätzlich §§ 13 bis 27 SprengmG (Hersteller und Händler brauchen für Sprengmittel nach § 25 ebenfalls einen Schein). Kein
  weiterer Fund.
* Rechtsprechung: Abfrage „Fluorierte Treibhausgase-Gesetz 2009 §7“, VwGH, wiederholt: 0 Treffer in den Rechtssätzen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 (Verbotsdatum) | Feld `verbotsdatum`; davor `nichtVerboten`; Beispiele an beiden Seiten. |
| 1.2 (Art 37 Abs 2 und 3) | `neueVoErfasst` und Kopf schließen die weitergeltenden Artikel ein. |
| 2.1 (Höchstmenge) | Docstring `scheinVorhanden`: Schein deckt Art und Menge, Überschreitung `offen`. |
| 2.2 (Art 11 Abs 1 bis 3) | bei `inVerbotsliste` und unter „Nicht modelliert“. |
| Klasse 3 | Ende vor Beginn `offen`; Antworten zu Übergabe und Verkaufsverbot ergänzt. `keinVerstoss` bei Straflosigkeit und lauter `nein` bleibt vorsichtig `offen`. |

Die zweite Prüfung der Aussagen (Verschulden, Befund zu § 43, Annahme bei der Dichtheitsprüfung, `verwaltung_nur_verordnung`) ist mit erledigt; dass `gericht` eine freie Eingabe ist, bleibt.
