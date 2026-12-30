# Review: Oö. LuftEG 2002, §§ 19 bis 22, 24, 28 bis 30, 42, 47 (30. Dezember 2026)

Geprüft: `AustrianLawLean/OoeLuftEG/{Abnahme,Bewilligung,Inspektion,Maengel,Strafen,Verfahren}.lean` und
`AustrianLawLean/Fragen/OoeLuftreinhaltung.lean`. Vorgehen: zuerst die Antworten und Grenztage nur aus dem Gesetzestext
bestimmt (RIS-Texte aus dem Zwischenspeicher), dann mit dem Modell verglichen. Kein Lake-Build, keine neuen
RIS-Abfragen. Die Gegenbeispiele sind am Code nachvollzogen, nicht ausgeführt. Inoffiziell, keine Rechtsauskunft.

Die zehn Antworten der Fragen und die nachgerechneten Grenztage (§ 20: 15. 3. 2027; § 21: 27. 7. und 1. 9. 2026;
§ 22: Jahrestag der Stilllegung; § 29a Abs 7: 29. 6. 2026; Mengen- und Leistungsschwellen) stimmen mit dem Text überein,
mit den unten genannten Einschränkungen.

## Klasse 1: falsches Ergebnis

### 1.1 Mitteilung schlägt jeden Untersagungsbescheid (`Verfahren.darfBeginnen`)

* **Wortlaut (§ 21 Abs 5):** „Gleiches gilt, wenn die Behörde der anzeigenden Person **vor Ablauf der genannten Frist**
  schriftlich mitteilt, dass eine Untersagung der Ausführung nicht erfolgen werde.“
* **Modell:** `else if mitteilung then some .ja`. Der Zeitpunkt der Mitteilung ist keine Eingabe, und `untersagt` wird
  nicht mehr gelesen.
* **Gegenbeispiel:** `darfBeginnen ⟨2026,6,1⟩ ⟨2026,12,1⟩ .achtWochen true (some ⟨2026,7,27⟩) .ja` ergibt `some .ja`,
  obwohl rechtzeitig untersagt wurde. Eine Mitteilung nach Fristablauf wirkt nach dem Text nicht.
* Der Docstring von `beginn_unvollstaendig` sagt außerdem „die schriftliche Mitteilung der Behörde erlaubt es immer“.
* **Vorschlag:** Eingabe `mitteilungAm : Option Datum`. Sie erlaubt den Beginn nur, wenn sie innerhalb der Frist liegt
  (bei unvollständiger Anzeige läuft die Frist noch nicht). Liegt daneben ein rechtzeitiger Bescheid vor, `.offen` oder
  `.nein`. Docstring anpassen, Grenzfälle als Sätze.

### 1.2 Erledigtes Verlängerungsansuchen: Hemmung fällt rückwirkend weg (`Verfahren.beginnErloschen`, `abnahmeErloschen`)

* **Wortlaut (§ 20 Abs 2):** „Wird das Ansuchen rechtzeitig gestellt, dann ist der Ablauf der Frist bis zur
  rechtskräftigen Entscheidung über den Verlängerungsantrag gehemmt.“
* **Modell:** Nur ein noch anhängiges Ansuchen ist darstellbar (`anhaengig`).
* **Gegenbeispiel:** Rechtskraft 15. 3. 2024, Ansuchen 1. 3. 2027, rechtskräftig abgewiesen am 1. 6. 2027, Baubeginn
  1. 4. 2027. Nach der Entscheidung bleibt nur `anhaengig := none`, und
  `beginnErloschen ⟨2024,3,15⟩ 0 (some ⟨2027,4,1⟩) … none` ergibt `some .erloschen`. Am 1. 4. 2027 war der Ablauf aber
  gehemmt, der Beginn also in der Frist.
* **Vorschlag:** Das Ansuchen als (Tag des Ansuchens, `Option` Tag der rechtskräftigen Entscheidung) führen. Handlungen
  bis zur Entscheidung sind bei rechtzeitigem Ansuchen `.nicht`. Was nach einer Abweisung von der Frist noch läuft,
  sagt der Text nicht (`.offen` oder als Lesart nennen).

## Klasse 2: irreführend oder zu weit

### 2.1 Vorläufige Bestätigung ohne die Erdgas-Ausnahme (`Abnahme.lean`, Befunde)

* „**Ohne Befund genügt seit Mai 2026 die vorläufige Bestätigung**“.
* **Wortlaut (§ 30 Abs 2):** Vor einem positiven Abnahmebefund dürfen Anlagen am Netz eines Erdgasunternehmens nur
  zum Probebetrieb versorgt werden. Das Modell selbst gibt dort `.nein` (`erdgas_braucht_befund`).
* **Vorschlag:** „…, außer beim Anschluss an ein Erdgasnetz (§ 30 Abs 2)“.

### 2.2 Verlängerte Behebungsfrist ohne ihre erste Voraussetzung (`Maengel.lean`, Befunde)

* „nur wenn bloß ein Austausch der Anlage hilft und die Feuerung höchstens 1 MW hat, bis zu zwei oder fünf Jahre“.
* **Wortlaut (§ 28 Abs 1a):** „Werden vorgeschriebene Emissionsgrenzwerte und Abgasverluste […] nicht eingehalten und
  kann die Behebung […] nur durch die Erneuerung der gesamten Anlage **oder eines wesentlichen Bauteils** davon
  erfolgen“.
* Ein anderer Mangel, der nur durch Austausch zu beheben ist, bekommt höchstens acht Wochen
  (`hoechstfrist` mit beiden Prozentwerten 0).
* **Vorschlag:** Die Überschreitung der Grenzwerte und den Austausch eines wesentlichen Bauteils nennen.

### 2.3 „Für jede Übertretung nach Abs 2“ ist nur an einer Tat bewiesen (`Strafen.lean`, Befunde, `ab_1MW_hoeher`)

* Der Satz prüft nur `brennstoffe47Z1`. Für `inspektionNichtVeranlasst47Z23b` gibt `hoechststrafeCent` auch ab 1 MW
  `none`.
* **Vorschlag:** Satz über alle `Tat` außer den ausgenommenen (Z 23b, erste Registrierung) und die Ausnahmen im Befund
  nennen.

## Klasse 3: kleinere Punkte

1. `Bewilligung.lagerEntscheidungsfrist`: Bei `gemeinsamLagerung = .offen` (etwa `⟨0,26,26,301⟩`) kommt `.dreiMonate`,
   obwohl die Anzeigepflicht offen ist. Der Docstring sagt „`keine` ohne Anzeigepflicht“. Die Ausnahmen nach § 2 Abs 3
   und § 3 Z 24 liest die Funktion nicht. Vorschlag: `.offen` durchreichen und im Docstring „setzt voraus, dass keine
   Ausnahme greift“ ergänzen.
2. `frage_lagerung`: `musterKeineAusnahme` nimmt auch an, dass kein anderes Landesrecht die Einhaltung sicherstellt
   (§ 2 Abs 3 Satz 2). Die Frage nennt nur Gewerbe- und Abfallrecht und „keine Heizung“. Vorschlag: in der Frage
   ergänzen.
3. `Abnahme.betriebZulaessigNachNachweis`: § 22 Abs 1a befreit nur von Abs 1. Für eine neue elektrische
   Nebenheizung gibt `ueberpruefungNoetig` `.nein`, `betriebZulaessigNachNachweis … .keiner` aber `.nein` (nicht in
   Betrieb nehmen). Ob Abs 5 dort gilt, ist eine Wortlautfrage. Vorschlag: nennen oder `.offen` mit eigener Eingabe.

## Klasse 4: Prosa

1. `Maengel.lean`, Geltungsbeginn: „Prüfungen davor liefern `none`“ gilt nur für `hoechstfrist`. `kontrolleRechtzeitig`,
   `anzeigePflicht` und `erdgasunternehmenVerstaendigen` haben keinen Stichtag.
2. `Verfahren.beseitigungsauftragVollstreckbar`: § 29 Abs 2 nennt „zurückgezogen, **zurückgewiesen** oder abgewiesen“.
   Docstring und Konstruktorname lassen die Zurückweisung aus.
3. `frage_ooeluftreinhaltung_erloschen`: „Bewilligung für eine Gasanlage“. § 20 betrifft die Bewilligung nach § 19
   Abs 1 (Gasfeuerung). Vorschlag: „Bewilligung nach § 19 für eine Gasfeuerung“.

## Ohne Befund

Zitate stichprobenweise gegen die RIS-Texte gelesen. Die Übergangsbestimmungen der Novelle LGBl. Nr. 30/2026 (Art II)
sind richtig wiedergegeben. Die Einordnung „ohne Wirkung“ für §§ 23, 26 und 46 wurde nachgelesen und bestätigt.

## Erledigung

| Nr. | Ergebnis |
| --- | --- |
| 1 | Behoben: `Verfahren.darfBeginnen` nimmt `mitteilungAm`; die Mitteilung zählt nur innerhalb der Frist, ein rechtzeitiger Untersagungsbescheid steht immer entgegen (`beginn_unvollstaendig`). |
| 2 | Behoben: `Verlaengerungsantrag` (eingebracht, abgewiesen); Hemmung bis zur Entscheidung, Restfrist danach `offen` (`hemmung_bis_entscheidung`). |
| 3 | Behoben: Befund in `Abnahme.lean` nennt die Ausnahme für den Erdgasanschluss (§ 30 Abs 2). |
| 4 | Behoben: Befund in `Maengel.lean` nennt Emissions- und Verlustüberschreitung und den wesentlichen Bauteil. |
| 5 | Behoben: `ab_1MW_hoeher` gilt für alle modellierten Taten außer Z 23b und der ersten Registrierung; Befund nennt die Ausnahmen. |
| 6 | Behoben: `lagerEntscheidungsfrist` reicht `offen` durch; Docstring nennt die Annahme zu den Ausnahmen. |
| 7 | Behoben: Frage nennt das andere Landesrecht. |
| 8 | Benannt: § 22 Abs 5 bei elektrischen Nebenheizungen steht unter ‚Nicht modelliert‘ und im Docstring. |
| 9 | Behoben: Geltungsbeginn auf `hoechstfrist` eingeschränkt. |
| 10 | Behoben: Konstruktor `erledigtOhneBewilligung`, Docstring nennt ‚zurückgewiesen‘. |
| 11 | Behoben: Frage spricht von der Bewilligung nach § 19 für eine Gasfeuerung. |
