# Review: Campingplatzgesetze Tirol, Vorarlberg, Salzburg (Verfahren, Betrieb, Strafen), 25. Dezember 2026

Geprüft: `TirCampG/{Verfahren,Strafen}.lean`, `VbgCampG/{Verfahren,Strafen}.lean`, `SbgCampG/{Verfahren,Strafen}.lean`,
`Fragen/CampingplatzVerfahren.lean`. Zuerst wurden die Gesetzestexte und die früheren Fassungen gelesen und die Fragen ohne Kenntnis
des Modells beantwortet, dann das Modell. Die Fälle unter 1, 2, 3, 6 (Ausgabe) sind mit `#eval` nachgerechnet.

## Bestätigt

* Die neun Fragen und die Randtage (2./3. Juli 2026; 6. Juli offen; 26./27. September 2021; 1. März 2026 und 3. März 2026;
  5./6. Oktober 2026; 1./2. Dezember 2026; 56/57 Tage; 10./11. Juli 2026) stimmen mit der eigenen Lösung überein, mit dem Vorbehalt in Fund 7.
* Die Beträge (Tirol 220/600 und 7 300; Vorarlberg 14 000/3 000/700; Salzburg 25 000/10 000/1 000) und die Zuordnung der Salzburger
  Verstöße in allen drei Fassungen stimmen.
* Der Wortlaut von § 15 Abs 1 Z 7 S.CampG (früher Z 4) lautet in allen gelesenen Fassungen tatsächlich ‚dafür sorgt‘ ohne ‚nicht‘.
* LVwG-2024/18/1327-2 trägt den Befund zum nicht angezeigten Mobilheim (Erwägungen gelesen, Zitat stimmt).

## Funde

### 1. Klasse 2: Sperre ist `offen`, obwohl der Auftrag feststehend nicht befolgt wurde

`VbgCampG/Verfahren.lean`, `massnahme`. `lebensgefahr` wird vor dem Auftrag ausgewertet:
`massnahme ⟨2026,1,1⟩ ⟨true, some false, false, false, .offen⟩ = some .offen`. § 12 Abs 1 Satz 2 ordnet die Sperre schon wegen der
Nichtbefolgung an, unabhängig von der Lebensgefahr (AGENTS.md: feststehend schlägt offen).
**Vorschlag:** `mangelhaft && auftragEntsprochen == some false` vor der Wertung nach `.sperren` führen; Beispiel in `sperre_stufen` ergänzen.

### 2. Klasse 2: Gehemmte Frist mit Ende am Wochenende wird als fest behandelt

`TirCampG/Verfahren.lean`, `hemmungsEnde`/`nachHemmung`. Anders als `behoerdenFrist` läuft das Ergebnis nicht durch die Lesart zu
§ 33 Abs 2 AVG. Im Beispiel von `hemmung_verlaengert` ist das spätere Ende der 14. August 2021 (Samstag); der 15. ist Feiertag und Sonntag.
`(hemmungsEnde ⟨2021,7,30⟩ ⟨2021,4,1⟩ ⟨2021,4,15⟩).rechtzeitig 16. 8. 2021 = .nein`, nach Annahme 1 müsste es `offen` sein.
**Vorschlag:** `Ende` von `(nachHemmung … t.1)` bis `fristendeAvg33 (nachHemmung … t.2)` bilden; Satz für den Montag danach.

### 3. Klasse 2: `ausfuehrung` übergeht die Hemmung des § 17 Abs 5

`TirCampG/Verfahren.lean`, `ausfuehrung`. Für eine am 26. März 2021 anhängige Anzeige mit Mobilheimen und fehlenden Unterlagen ist die
Frist des § 4 Abs 4 gehemmt und kann sich verlängern. `ausfuehrung ⟨2021,1,15⟩ ⟨2021,5,18⟩ .keine ⟨2021,1,15⟩ false = .erlaubt`, ohne
dass danach gefragt wird; `hemmungsEnde` ist mit `ausfuehrung` nicht verbunden. `hemmungsEnde` selbst hat auch keine Eingabe für die im
Doc-Kommentar genannte Voraussetzung (am 26. März 2021 anhängig, Mobilheime) und rechnet für beliebige Daten.
**Vorschlag:** Eingabe in `ausfuehrung` (anhängig mit Mobilheimen und Unterlagen nachgefordert, dann `offen` oder mit `hemmungsEnde`),
oder die Grenze in Doc-Kommentar, Kopf und ‚Nicht modelliert‘ nennen und Anzeigen vor dem 26. März 2021 mit solcher Lage `offen` lassen.

### 4. Klasse 2: Vor November 2014 gab es § 4 Abs 5 (Schweigen erlaubt) nicht

`TirCampG/Verfahren.lean`, `ausfuehrung`, `zwei_monate_frueher`, Kopf. Die Fassung `LTI40002804` (2001 bis 2014) hat keinen Satz
‚so darf es ausgeführt werden‘; ihr Abs 5 betrifft die Hinterlegung (nachgelesen in den früheren Fassungen). Das Modell gibt trotzdem
`ausfuehrung ⟨2013,3,4⟩ ⟨2013,5,7⟩ .keine … = .erlaubt` und stützt sich laut Doc-Kommentar auf § 4 Abs 5.
Das Ergebnis lässt sich nur als Umkehrschluss vertreten (alter § 4 Abs 8: Untersagung ‚bis zum Ablauf dieser Frist‘; § 16 Abs 1 lit d).
**Vorschlag:** vor dem 26. November 2014 bei Schweigen `.offen`, oder den Umkehrschluss ausdrücklich als Lesart mit Gegenlesart führen.

### 5. Klasse 2: Befristete oder teilweise Einstellung lässt das Betriebsrecht ohne Vorbehalt erlöschen

`SbgCampG/Verfahren.lean`, `betriebsrechtErloschen`, `Anlass.einstellungAngeordnet`. § 11 Abs 3 erlaubt auch die teilweise und (Z 4)
die bloß zeitlich begrenzte Einstellung. § 12 Abs 1 lit b sagt nicht, was diese für das Betriebsrecht bedeuten; das Modell gibt immer `true`
(Erlöschen samt Räumungspflicht nach Abs 2 nach einer befristeten Einstellung).
**Vorschlag:** Eingaben ‚gänzlich‘ und ‚befristet‘; nur gänzlich und unbefristet `ja`, sonst `offen` (Ergebnistyp `Wertung`), Lesart im Kopf.

### 6. Klasse 2: Fehlende Voraussetzungen der Wohnmobil-Campingplätze

a) `SbgCampG/Verfahren.lean`, `aufWohnmobilPlatz`: jedes Wohnmobil ist `some true`. Nach § 2 Z 2a ist der Platz ausschließlich für
Wohnmobile ‚mit fest verbauten, geschlossenen Abwasser- und Fäkaltanks bzw Kassettentoiletten‘ bereitgestellt.
**Vorschlag:** Eingabe im Konstruktor `wohnmobil`, Ergebnis ohne Tank `some false` oder `offen`.

b) `einstellungsgrund`, `Gruende.ohneBewilligung`: Ein Wohnmobil-Campingplatz braucht keine Bewilligung, und § 12a Abs 1 erklärt
Anordnungen, die sich auf ‚Bewilligungen‘ beziehen, für die §§ 10 und 11 als nicht anwendbar. Wer `ohneBewilligung := true` setzt, erhält
`some .ja` (Z 3). **Vorschlag:** Eingabe ‚Wohnmobil-Campingplatz‘, die Z 3 ausschaltet, oder Ausschluss im Doc-Kommentar und Kopf.

### 7. Klasse 3: § 15 Abs 1 Z 9 iVm § 10 als möglicher zweiter Straftatbestand fehlt

`SbgCampG/Strafen.lean`, Befund zu `verantwortlicher_offen`, `frage_sbg_verantwortlicher`. Z 9 bestraft, wer entgegen § 10 nicht dafür
sorgt, dass während des Betriebs ‚den Vorgaben dieses Gesetz‘ entsprochen wird; § 9 Abs 2 ist eine solche Vorgabe (10 000 Euro, nicht
1 000). Ob der Auffangtatbestand greift, ist offen; das Ergebnis `offen` bleibt richtig, die Begründung ist unvollständig. Im Prüfblatt
steht § 10 als ‚ohne Wirkung‘. **Vorschlag:** die zweite Lesart in Befund und Antwort nennen.

### 8. Klasse 3: `bodenbelag_vwgh` sagt mehr, als bewiesen ist

`VbgCampG/Verfahren.lean`. Der Satz entfaltet nur `.sonstigeAnlage` und `.unterbauImVorzelt true`; ein Bodenbelag kommt in ihm nicht vor.
‚Unter dem Vorzelt ist er ein Unterbau‘ steht nicht im Rechtssatz. Dieser nennt (nach den Materialien 2019) den nicht überdachten
Sitzplatz mit Bodenbelag im Eingangsbereich als Beispiel eines festen **Anbaus** (lit b), der also zulässig sein kann.
**Vorschlag:** Docstring und Befund auf den Rechtssatz beschränken (bauliche Anlage, Ausnahmen lit a bis c, im Eingangsbereich als Anbau
möglich), den Satz als ausgewiesene Entfaltung kennzeichnen und nicht als Rechtsprechungssatz in der Modultabelle führen.

### 9. Klasse 3: § 4 Abs 8 und 9 Tirol nur zum Teil

`TirCampG/Verfahren.lean`. a) § 4 Abs 9 Satz 2 (vorzeitig begonnen und dann untersagt: Wiederherstellung) hat weder Funktion noch Eintrag
unter ‚Nicht modelliert‘, obwohl Kopf und Modultabelle Abs 9 nennen. b) `ohneAnzeige` gibt nach rechtzeitiger nachträglicher Anzeige auch
ein Jahr später `.fortsetzungUntersagen` (`⟨2026,3,2⟩ ⟨2027,3,2⟩ (some ⟨2026,3,10⟩) false`), obwohl nach vier Monaten Schweigen § 4 Abs 5
greifen kann. **Vorschlag:** a) ergänzen oder ausweisen; b) nach Ablauf der Frist der nachträglichen Anzeige `.offen`/`.keineAnordnung`
oder die Grenze nennen.

### 10. Klasse 3: `anordnung` ist `offen`, wo beide Verfeinerungen gleich ausgehen

`VbgCampG/Verfahren.lean`, `anordnung`. Mit drei Strafen, Befürchtung `.ja`, `sonstigesVerhalten := .offen` und `mildereGenuegt := .nein`
kommt `.offen`; bei lit c wie ohne lit c ist aber zu untersagen.
**Vorschlag:** Zweig `.offen, .ja` mit `mildereGenuegt = .nein` nach `.untersagen`.

### 11. Klasse 3: Judikatursuche unvollständig

Die Abfrage nach der Norm ‚CampingG Tir 2001 §4‘ (LVwG) liefert 16 Treffer, die im Prüfblatt nicht vorkommt. Darunter: LVwG-2021/22/2370-13
(wendet § 4 Abs 4 und 5 an; der Kopf sagt, zur Frist sei nichts gelesen) und LVwG-2024/34/1628-15 (Monatsfrist des § 4 Abs 8 bei
Mobilheimen über § 4 Abs 11). Von den drei Treffern zu § 16 fehlt im Kopf von `TirCampG/Strafen.lean` LVwG-2025/15/3075-1 (zu lit c:
Parkplatz ohne Mindestinfrastruktur ist kein Campingplatz, ordentliche Revision zugelassen).
**Vorschlag:** die Entscheidungen lesen und im Kopf nennen.

### 12. Klasse 4

* Versuch: Die Titel und Modultabellen beider Strafmodule (`TirCampG`, `VbgCampG`) nennen ihn (Abs 2 bzw. Abs 3), modelliert ist er nicht.
* `VbgCampG/Strafen.lean`: Befund ‚Solange der Zustand anhält, beginnt die Verjährung nicht‘ widerspricht Annahme 2 (das Modell sagt
  darüber nichts) und ist nicht bewiesen. `dauerdelikt` hat keinen Stichtag; die Fassung 2015 hatte noch keinen Abs 4.
* `VbgCampG/Verfahren.lean`, Annahme 2: Die bis 10. Juli 2026 geltende Grenze von 45 m² in § 9 Abs 1 wird nirgends erwähnt;
  `bauteilZulaessig` gibt für diese Zeit `some true` ohne sie.
* `TirCampG/Strafen.lean`: `aendertPlatz` heißt im Befund ‚Wertung‘, ist aber `Bool`; Annahme 2 (lit f ab LGBl 48/2021) hat im Code keine
  Entsprechung.
* `SbgCampG/Strafen.lean`: Mit LGBl 64/2026 ist nicht nur die Strafe, sondern die Überprüfungspflicht selbst entfallen.
* `TirCampG/Verfahren.lean`, `nachHemmung`: Der Parameter `randtage` ist die Zahl aller gehemmten Tage; der Name führt irre.
* Der Redaktionsfehler in § 15 Abs 1 Z 7 S.CampG ist nach AGENTS.md 4.8a ein Fall für `site/fehler/` (ein Issue darf die Flotte nicht
  eröffnen).

## Prüfblatt

Erneut gelesen: Tir § 7 (Befugnisse, keine Wirkung: bestätigt), Vbg § 10 (Abs 2 trägt die Haftung des Inhabers für § 9 über § 19 Abs 1
lit d; auf die neuen Ergebnisse ohne Wirkung), Sbg § 10 (**nicht** ohne Wirkung, siehe Fund 7). Wiederholte Abfragen: VwGH zu
‚CampingplatzG Vlbg 1981 §9‘ (ein Treffer, wie angegeben, siehe Fund 8); LVwG und VwGH zu ‚CampingG Tir 2001 §4‘ (siehe Fund 11).

## Erledigung

| Fund | Entscheidung |
|---|---|
| 1 | Behoben: Nichtbefolgung führt vor der Wertung zur Sperre; Beispiel in `sperre_stufen`. |
| 2 | Behoben: das obere Ende läuft durch die Lesart zu § 33 Abs 2 AVG; `hemmung_verlaengert` erwartet `offen` bis 16. August. |
| 3 | Behoben: `ausfuehrung` hat die Eingabe `mobilheime`; bei möglicher Hemmung `offen` (`schweigen_mit_hemmung`). |
| 4 | Behoben (in der früheren Fassung nachgelesen): vor dem 26. November 2014 ist Schweigen nach Fristablauf `offen`. |
| 5 | Behoben: Eingaben ‚gänzlich‘ und ‚befristet‘, Ergebnis `Wertung`; nur gänzlich und unbefristet `ja`. |
| 6 | Behoben: a) Eingabe `festerTank`, ohne Tank `offen`; b) Eingabe `wohnmobilPlatz` schaltet Z 3 aus. |
| 7 | Behoben: die Lesart über § 15 Abs 1 Z 9 iVm § 10 steht im Befund und in der Antwort. |
| 8 | Behoben: Satz heißt `bodenbelag_anlage`, ist als ausgewiesen gekennzeichnet und kein Schlüsselsatz mehr. |
| 9 | Behoben: Abs 9 Satz 2 steht unter ‚Nicht modelliert‘; nach rechtzeitiger Nachanzeige ohne Untersagung `keineWiederherstellung`. |
| 10 | Behoben: eigener Zweig nach `untersagen`, mit Beispiel. |
| 11 | Behoben: LVwG-2021/22/2370-13, LVwG-2024/34/1628-15 und LVwG-2025/15/3075-1 stehen in den Köpfen. |
| 12 | Versuch, Verjährung, `dauerdelikt` mit Stichtag, 45 m², `aendertPlatz`, lit f, Überprüfungspflicht und `randtage` berichtigt. Kein Eintrag unter `site/fehler/`: er verlangt ein Issue, das bei diesem Beitrag nicht eröffnet wurde; der Fehler steht im Modulkopf. |
