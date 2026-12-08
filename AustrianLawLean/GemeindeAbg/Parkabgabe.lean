import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Parkgebühren und Kurzparkzonenabgaben der Gemeinden in den Ländern außer Wien (Landesrecht, Rahmen der Gemeindeabgabe)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`); die Fassung ab 1. Jänner 2027
(`--datum 2027-01-01`, Vergleich der Dokumente und Inkrafttretensdaten) ist bei allen gelesenen Gesetzen gleich. Wien ist `WrParkG.Parkometer` (nicht verändert; hier nur `anderesModul`).
Rechtsgrundlage der Gemeinden für Kurzparkzonen ist § 17 Abs 3 Z 5 FAG 2024 (`NOR40258545`): „Abgaben für das Abstellen mehrspuriger Kraftfahrzeuge in Kurzparkzonen gemäß § 25 StVO 1960“, ausgenommen (lit a bis g) Einsatzfahrzeuge
und Fahrzeuge im öffentlichen Dienst, Straßendienst und Müllabfuhr, Ärzte im Einsatz, der ambulante Pflegedienst, Inhaber eines Parkausweises nach § 29b StVO 1960, Fahrzeuge des Bundes, einer anderen Gebietskörperschaft oder eines Gemeindeverbandes (ausgenommen Personenkraftwagen)
und Fahrzeuge, die nur zum Aus- und Einsteigen oder zum Laden halten. Der **Satz** der Gemeinde (Verordnung oder Beschluss) ist im Modell eine **Eingabe**; das Landesgesetz nennt den Rahmen.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Kurzparkzonengebührengesetz (KPZGG), §§ 1, 2, 6 | `LBG40007187`, `LBG40007188`, `LBG40012804` |
| Kärnten | Kärntner Parkraum- und Straßenaufsichtsgesetz (K-PStG), §§ 1, 2, 4 | `LKT40009848`, `LKT40020055`, `LKT40009851` |
| Niederösterreich | Kraftfahrzeugabstellabgabegesetz, §§ 1, 4, 8 | `LNO40004090`, `LNO40050489`, `LNO40050493` |
| Oberösterreich | Parkgebühren- und Straßenaufsichtsorganegesetz, §§ 1, 3, 5 | `LOO40025115`, `LOO40018968`, `LOO40018970` |
| Salzburg | Parkgebührengesetz, §§ 1 bis 3 | `LSB40025911`, `LSB40006950`, `LSB40006951` |
| Steiermark | Parkgebührengesetz 2006, §§ 1, 3, 6 | `LST40020580`, `LST40030975`, `LST40030977` |
| Tirol | Parkabgabegesetz 2006, §§ 1, 3, 5 bis 7 | `LTI40036228`, `LTI40017427`, `LTI40036229`, `LTI40036230`, `LTI40036231` |
| Vorarlberg | Parkabgabegesetz, §§ 1, 4, 6, 6a, 9 | `LVB40004896`, `LVB40045418`, `LVB40045420`, `LVB40045421`, `LVB40045424` |

Zitate (Wortlaut RIS):
* **Burgenland, §§ 1, 2 und 6 (`LBG40007187`, `LBG40007188`, `LBG40012804`):** „Die Höhe der Kurzparkzonengebühr ist vom Gemeinderat durch Verordnung festzusetzen.“ (keine Grenze im Gesetz); Befreiungen Z 1 bis 7, darunter Z 6: „Fahrzeuge, die für den Bund, eine andere Gebietskörperschaft oder einen Gemeindeverband zugelassen sind, ausgenommen Personenkraftwagen“.
  Das Gesetz erfasst nur Kurzparkzonen („Kurzparkzonengebühr“).
* **Kärnten, §§ 2 und 4 (`LKT40020055`, `LKT40009851`):** „Über § 1 hinaus werden die Gemeinden ermächtigt, durch Beschluss des Gemeinderates auf Straßen mit öffentlichem Verkehr (§ 1 StVO 1960) außerhalb von Kurzparkzonen für das Abstellen von mehrspurigen Kraftfahrzeugen eine Parkgebühr auszuschreiben.“
  „Sie darf 0,90 Euro für jede angefangene halbe Stunde der Abstelldauer nicht überschreiten.“ „Die Pauschalgebühr darf 50 Euro für jeden angefangenen Monat nicht überschreiten.“ Die Höchstgrenze gilt für die Parkgebühr außerhalb von Kurzparkzonen, **nicht** für die Kurzparkzonengebühr (§ 1, keine Grenze im Wortlaut).
* **Niederösterreich, § 4 Abs 1 (`LNO40050489`):** „Die Parkabgabe darf höchstens € 2,- pro Stunde betragen.“ Für die Kurzparkzonenabgabe nennt der Absatz keine Grenze. § 4 Abs 2: „Die Abgaben sind für angefangene halbe oder ganze Stunden festzusetzen“.
* **Oberösterreich, § 3 Abs 1 (`LOO40018968`):** „Die Gebühr darf für das Abstellen von Fahrzeugen, die für den Bund, eine andere Gebietskörperschaft oder einen Gemeindeverband zugelassen sind, ausgenommen Personenkraftwagen, nicht niedriger als mit 20 Cent und nicht höher als mit 1 Euro für jede angefangene halbe Stunde festgesetzt werden.“
  Für alle anderen Fahrzeuge nennt das Gesetz keine Grenze. § 5 Abs 1 (`LOO40018970`): „Für das Abstellen folgender mehrspuriger Kraftfahrzeuge darf keine Parkgebühr ausgeschrieben und festgesetzt werden:“ (Z 1 bis 6, **ohne** die Fahrzeuge der Gebietskörperschaften).
* **Salzburg, § 1 Abs 3 (`LSB40025911`):** „Außerhalb von Kurzparkzonen darf die Parkgebühr nicht höher als mit 0,70 € für jede halbe Stunde, der Einhebungszuschlag nicht höher als mit 36 € und der Erhöhungsbetrag nicht höher als mit 22 € festgelegt werden.“
  „Eine Einhebung der Parkgebühr nur als Tagespauschale ist möglich, wobei die Höhe der Tagespauschale das Zwölffache des Betrages in Satz 1 nicht überschreiten darf.“
* **Steiermark, § 3 Abs 1 (`LST40030975`):** „Die Höhe der Abgabe ist je halbe Stunde bis zum Ausmaß von 1,60 Euro durch Verordnung festzusetzen.“ (§ 3 gilt für die gebührenpflichtigen Parkplätze des § 1 Abs 2, das sind die Straßen außerhalb von Kurzparkzonen). Der Wortlaut der Ausnahmen in § 6 Abs 1 gilt nur für die Abgabe nach § 1 Abs 2.
* **Tirol, §§ 1 und 5 bis 7 (`LTI40036228`, `LTI40036229`, `LTI40036230`, `LTI40036231`):** „Die Höhe der Parkabgabe ist mit höchstens 1,1 Euro je angefangene halbe Stunde der Dauer des Abstellens eines Kraftfahrzeuges festzusetzen“; Parkzonen-Pauschale „mit höchstens 18,5 Euro“ für jeden angefangenen Monat; Beherbergungsbetriebe „mit höchstens 73,– Euro“ je Monat oder „für jeden angefangenen Tag mit höchstens 11,– Euro“.
  Das Gesetz gilt für das Abstellen außerhalb von Kurzparkzonen (§ 1 Abs 1); für Kurzparkzonen gelten nach § 1 Abs 2 nur einzelne Bestimmungen, nicht § 5.
* **Vorarlberg, § 4 Abs 2 und 3, § 6a Abs 3, § 9 (`LVB40045418`, `LVB40045421`, `LVB40045424`):** „Die Abgabe hat auf Verkehrsflächen, die keine Kurzparkzonen sind, für jede angefangene Stunde mindestens 1 Euro und höchstens 2,70 Euro zu betragen.“
  „Die im Abs. 2 angeführten Beträge erhöhen sich jeweils um 10 %, wenn, ausgehend vom 1. Jänner 2025, der vom Amt der Landesregierung kundgemachte Lebenshaltungskostenindex in diesem Ausmaß gestiegen ist.“ Der Pauschalbetrag darf „höchstens 1.043 Euro betragen“.
  Übergangsbestimmung § 9: „Bis zum Ablauf des 31. Dezember 2025 treten a) in § 4 Abs. 2 anstelle des Betrages „1 Euro“ der Betrag „90 Cent“, anstelle des Betrages „2,70 Euro“ der Betrag „2,50 Euro““ (Gültigkeitsbeginn der heutigen Beträge: 1. Jänner 2026; Pauschale vorher 988,60 Euro).

## Rechtsprechung

* VwGH 16. 4. 2026, Ra 2023/16/0108 (Linzer Parkgebührenverordnung § 4 lit d, § 29b StVO 1960, Oö. Parkgebührengesetz): Rechtssatz: Die Befreiung knüpft an zwei Voraussetzungen an, den gültigen Parkausweis für Behinderte und die Kennzeichnung des Fahrzeugs mit dem Ausweis; sie gilt „nicht bereits dann“, wenn eine Person Inhaberin eines Parkausweises ist, sondern nur, wenn das Fahrzeug mit dem Ausweis „gekennzeichnet“ ist (bei mehrspurigen Fahrzeugen hinter der Windschutzscheibe gut erkennbar). Das Modell bildet die Kennzeichnung als Eingabe `Fahrzeug.gekennzeichnet` ab.
* VwGH 4. 9. 2008, 2005/17/0025 (Salzburger Parkgebührengesetz § 3 Abs 4 und 5): Die Vorschreibung an den Zulassungsbesitzer ohne Ermittlung des Lenkers stimmt mit den Bestimmungen nicht überein (Rechtssatz, ältere Fassung des Gesetzes). Schuldner ist der Lenker (§ 3 Abs 1); nicht modelliert.
* VfGH 4. 10. 2022, V15/2021 (Tiroler Parkabgabegesetz 2006, Parkraumbewirtschaftungsverordnung): Verordnungsprüfung; nicht im Einzelnen gelesen. Der Rahmen der Abgabe ist durch diese Rechtsprechung nicht verändert gelesen.
* Gefestigte Rechtsprechung mit Zahlen zu den Sätzen liegt nicht vor. **Kein Praxisfall** (genannt in der Paketdatei unter `offen`).

## Befunde

* **Die Höchstgrenzen gelten nur außerhalb von Kurzparkzonen.** In Kurzparkzonen kennt keines der gelesenen Landesgesetze eine Grenze für die Gemeinde (nur Oberösterreich für Fahrzeuge des Bundes und ähnliche: 20 Cent bis 1 Euro je halbe Stunde, `ooe_bund_im_rahmen`); `kurzparkzone_ohne_grenze`.
  Der Eintrag der Kärntner Zeile in der Steuerübersicht, die 0,90 Euro gälten für die Kurzparkzonengebühr, war falsch (`ktn_hoechstsatz`).
* **Burgenland und Oberösterreich regeln die Abgabe nur in Kurzparkzonen**, Kärnten, Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg auch außerhalb (`aussen_nicht_geregelt`). Die Steiermark und Tirol regeln die Höhe außerhalb von Kurzparkzonen, nicht in ihnen.
* **Vorarlberg: Mindest- und Höchstsatz außerhalb von Kurzparkzonen seit 1. 1. 2026 1 Euro und 2,70 Euro je Stunde** (davor, RIS-Fassungen 1. 6. 2022 bis 11. 12. 2025, 0,70 und 2 Euro; die Novelle LGBl. Nr. 79/2025 gilt nach der RIS-Fassung ab 14. 12. 2025, ihr § 9 setzt für die Tage bis 31. 12. 2025 0,90 und 2,50 Euro; das Jahresmodell nimmt die Fassung am 1. Jänner); eine Verlautbarung der indexierten Beträge (§ 4 Abs 3) wurde **nicht gefunden** (`vbg_stichtag_2026`).
* **Oberösterreich: der Wortlaut nimmt Fahrzeuge der Gebietskörperschaften nicht aus** (§ 5 Abs 1 Z 1 bis 6), während § 17 Abs 3 Z 5 lit f FAG 2024 sie ausnimmt (außer Pkw) und § 3 Abs 1 für sie 20 Cent bis 1 Euro je halbe Stunde vorsieht. Das ist eine **Spannung**, deren Auflösung nicht geklärt ist (`ooe_befreiung_abweichung`); das Modell wendet für diese Fahrzeuge den Rahmen des § 3 Abs 1 an (`rahmenFuer`, `ooe_bund_abgabe`).
  Eine Verordnung der Landesregierung nach § 3 Abs 2 (Änderung nach dem VPI 2015 ab 20 vH) wurde nicht gefunden (Landesrecht und Landesgesetzblattsuche).
* **Salzburg: Tagespauschale höchstens das Zwölffache des Höchstsatzes von 0,70 Euro, also 8,40 Euro, nur außerhalb von Kurzparkzonen** (`sbg_tagespauschale`, aus dem Rahmen ausgewiesen).

**Annahmen:** (1) Beträge in Cent je Zeiteinheit: „angefangene halbe Stunde“ (Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol) oder „angefangene Stunde“ (Niederösterreich, Vorarlberg, dort gewählt; Niederösterreich lässt halbe oder ganze Stunden zu, hier ganze). Die Abgabe ist Satz mal Zahl der angefangenen Einheiten (Aufrundung, keine Rundung von Beträgen).
(2) Die Befreiungen nach § 17 Abs 3 Z 5 FAG 2024 gelten in jeder Kurzparkzone in jedem Land außer der Fahrzeuge der Gebietskörperschaften in Oberösterreich (Wortlaut des § 5, Spannung). Außerhalb von Kurzparkzonen gelten die Befreiungen der Landesgesetze (Kärnten verweist auf die des FAG, Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg nennen dieselben sieben Gruppen).
(3) Der behauptete Befreiungsgrund und die Kennzeichnung sind **Eingaben**; das Modell prüft sie nicht. Die Kennzeichnung ist nur bei Ärzten, ambulantem Pflegedienst und Parkausweis nach § 29b verlangt (`verlangtKennzeichnung`; die anderen Gruppen nennen den Wortlaut ohne Kennzeichnung). Einspurige Fahrzeuge sind nicht abgabepflichtig (alle Gesetze sprechen von „mehrspurigen“ Kraftfahrzeugen). (4) Die Fassung ist die am 1. Jänner des Kalenderjahres; nur Vorarlberg hat vor 2026 andere Beträge (unterjährige Änderung 2025: siehe Befund).

## Nicht modelliert

* Schuldner (Lenker; Salzburg und Steiermark: Zulassungsbesitzer bei nachträglicher Vorschreibung), Fälligkeit, Einhebungszuschlag und Erhöhungsbetrag (Salzburg bis 36 und 22 Euro), Strafen (Burgenland bis 220 Euro, Kärnten bis 1000 Euro, Niederösterreich 220 Euro, Oberösterreich 220 Euro, Steiermark bis 365 Euro, Tirol bis 370 Euro, Vorarlberg bis 600 Euro), Ausgleichsabgabe für Stellplätze (Kärnten § 14), Anrainer- und Bewohnerzonen außer der Höchstgrenze der Pauschalen, Vorarlberger Sonderfälle (die ersten 1,5 Stunden, 6 bis 12 Stunden, Fahrzeuge über neun Meter), kürzere Zeiteinheiten.
* Die Verordnungen der Gemeinden, die Abstelldauer der Kurzparkzone (Straßenverkehrsrecht), die Stadt Wien (`WrParkG.Parkometer`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Parkabgabe

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Wo das Fahrzeug abgestellt wird. -/
inductive Ort where
  /-- In einer Kurzparkzone nach § 25 StVO 1960. -/
  | kurzparkzone
  /-- Auf einer Straße mit öffentlichem Verkehr außerhalb von Kurzparkzonen. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- Die Zeiteinheit, in der das Landesgesetz den Rahmen nennt. -/
inductive Einheit where
  /-- Je angefangene halbe Stunde (30 Minuten). -/
  | halbeStunde
  /-- Je angefangene Stunde (60 Minuten). -/
  | stunde
  deriving DecidableEq, Repr

/-- Die Länge der Einheit in Minuten. -/
def Einheit.minuten : Einheit → Nat
  | .halbeStunde => 30
  | .stunde => 60

/-- Der Rahmen für den Satz der Gemeinde: Zeiteinheit, Mindestsatz (0: keiner im Wortlaut) und Höchstsatz (`none`: keiner im Wortlaut) in Cent je Einheit. -/
structure Rahmen where
  /-- Die Zeiteinheit des Rahmens. -/
  einheit : Einheit
  /-- Mindestsatz in Cent je Einheit. -/
  min : Nat
  /-- Höchstsatz in Cent je Einheit (`none`: nicht begrenzt). -/
  max : Option Nat
  deriving DecidableEq, Repr

/-- Eine Gruppe von Fahrzeugen, für die keine Abgabe zu entrichten ist (nach § 17 Abs 3 Z 5 lit a bis g FAG 2024). -/
inductive Befreiung where
  /-- Einsatzfahrzeug oder Fahrzeug im öffentlichen Dienst (§§ 26, 26a StVO 1960). -/
  | einsatz
  /-- Fahrzeug des Straßendienstes oder der Müllabfuhr (§ 27 StVO 1960). -/
  | strassendienst
  /-- Fahrzeug eines Arztes bei einer Fahrt zur ärztlichen Hilfe, mit Tafel gekennzeichnet. -/
  | arzt
  /-- Fahrzeug des diplomierten ambulanten Pflegedienstes, mit Tafel gekennzeichnet. -/
  | pflegedienst
  /-- Fahrzeug eines Inhabers eines Parkausweises nach § 29b StVO 1960, mit dem Ausweis gekennzeichnet. -/
  | behindertenausweis
  /-- Fahrzeug des Bundes, einer anderen Gebietskörperschaft oder eines Gemeindeverbandes, ausgenommen Personenkraftwagen. -/
  | gebietskoerperschaft
  /-- Fahrzeug, das nur zum Aus- oder Einsteigen oder für eine Ladetätigkeit hält. -/
  | ausEinsteigenLaden
  deriving DecidableEq, Repr

/-- Ein abgestelltes Fahrzeug. -/
structure Fahrzeug where
  /-- Ein mehrspuriges Kraftfahrzeug (nur solche sind abgabepflichtig). -/
  mehrspurig : Bool
  /-- Behaupteter Befreiungsgrund (Eingabe, nicht geprüft). -/
  grund : Option Befreiung
  /-- Das Fahrzeug ist so gekennzeichnet, wie die Befreiung es verlangt (Tafel, Ausweis hinter der Windschutzscheibe; Eingabe). -/
  gekennzeichnet : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis für ein Abstellen. -/
inductive Ergebnis where
  /-- Keine Abgabe, weil die Gruppe befreit ist. -/
  | befreit (weil : Befreiung)
  /-- Die Abgabe in Cent. -/
  | betrag (cent : Nat)
  /-- Der Satz der Gemeinde liegt außerhalb des Rahmens. -/
  | satzUnzulaessig
  /-- Das Landesgesetz regelt das Abstellen an diesem Ort nicht. -/
  | nichtGeregelt
  /-- Einspuriges Fahrzeug: nicht abgabepflichtig. -/
  | nichtMehrspurig
  /-- Wien: `WrParkG.Parkometer`. -/
  | anderesModul
  deriving DecidableEq, Repr

/-- Der Rahmen je Land, Kalenderjahr (Fassung am 1. Jänner) und Ort (`none`: das Landesgesetz regelt diesen Ort nicht). Nur Vorarlberg hat vor 2026 andere Beträge: bis zur Novelle LGBl. Nr. 79/2025 (RIS-Fassungen 1. 6. 2022 bis 11. 12. 2025) mindestens 70 Cent und höchstens 2 Euro je Stunde; ab dem Inkrafttreten der Novelle (RIS-Fassung ab 14. 12. 2025) gilt § 9 mit 0,90 und 2,50 Euro bis 31. 12. 2025, danach 1 und 2,70 Euro. Das Modell nimmt die Fassung am 1. Jänner des Jahres: 2025 also 0,70 bis 2 Euro. Vor 2022 wurde die Fassung nicht gelesen. -/
def rahmen (l : Land) (jahr : Nat) (o : Ort) : Option Rahmen :=
  match l, o with
  | .burgenland, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .burgenland, .ausserhalb => none
  | .kaernten, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .kaernten, .ausserhalb => some ⟨.halbeStunde, 0, some 90⟩
  | .niederoesterreich, .kurzparkzone => some ⟨.stunde, 0, none⟩
  | .niederoesterreich, .ausserhalb => some ⟨.stunde, 0, some 200⟩
  | .oberoesterreich, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .oberoesterreich, .ausserhalb => none
  | .salzburg, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .salzburg, .ausserhalb => some ⟨.halbeStunde, 0, some 70⟩
  | .steiermark, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .steiermark, .ausserhalb => some ⟨.halbeStunde, 0, some 160⟩
  | .tirol, .kurzparkzone => some ⟨.halbeStunde, 0, none⟩
  | .tirol, .ausserhalb => some ⟨.halbeStunde, 0, some 110⟩
  | .vorarlberg, .kurzparkzone => some ⟨.stunde, 0, none⟩
  | .vorarlberg, .ausserhalb => if jahr < 2026 then some ⟨.stunde, 70, some 200⟩ else some ⟨.stunde, 100, some 270⟩
  | .wien, _ => none

/-- Ist die Gruppe in diesem Land an diesem Ort befreit? Oberösterreich nimmt Fahrzeuge der Gebietskörperschaften nicht aus (§ 5 Abs 1 Z 1 bis 6, Spannung zum FAG 2024). -/
def befreit (l : Land) (b : Befreiung) : Bool :=
  match l, b with
  | .oberoesterreich, .gebietskoerperschaft => false
  | _, _ => true

/-- Liegt der Satz im Rahmen? -/
def imRahmen (r : Rahmen) (satz : Nat) : Bool :=
  decide (r.min ≤ satz) && (match r.max with | none => true | some m => decide (satz ≤ m))

/-- Die Zahl der angefangenen Einheiten bei einer Parkdauer in Minuten (aufgerundet). -/
def einheiten (e : Einheit) (minuten : Nat) : Nat := (minuten + e.minuten - 1) / e.minuten

/-- Der Rahmen für Fahrzeuge des Bundes und ähnlicher Halter in Oberösterreich (§ 3 Abs 1): 20 Cent bis 1 Euro je halbe Stunde. -/
def ooeBundRahmen : Rahmen := ⟨.halbeStunde, 20, some 100⟩

/-- Verlangt die Befreiung eine Kennzeichnung? Ja bei Ärzten (Tafel nach § 24 Abs 5 StVO 1960), beim ambulanten Pflegedienst (Tafel nach § 24 Abs 5a) und bei Inhabern eines Parkausweises nach § 29b (Ausweis hinter der Windschutzscheibe); die übrigen Gruppen nennen das Gesetz ohne Kennzeichnung (§ 17 Abs 3 Z 5 lit a, b, f, g FAG 2024, Oö. § 5 Abs 1 Z 1, 2, 6). -/
def verlangtKennzeichnung : Befreiung → Bool
  | .arzt => true
  | .pflegedienst => true
  | .behindertenausweis => true
  | _ => false

/-- Der Rahmen für den Parkvorgang eines Fahrzeugs: In Oberösterreich gilt für Fahrzeuge des Bundes, einer anderen Gebietskörperschaft oder eines Gemeindeverbandes (ausgenommen Pkw) der Rahmen des § 3 Abs 1 (20 Cent bis 1 Euro je halbe Stunde), sonst der Rahmen des Landes. Wo das Land den Ort nicht regelt, bleibt es bei `none`. -/
def rahmenFuer (l : Land) (jahr : Nat) (o : Ort) (g : Option Befreiung) : Option Rahmen :=
  match rahmen l jahr o with
  | none => none
  | some r => if l = .oberoesterreich ∧ g = some .gebietskoerperschaft then some ooeBundRahmen else some r

/-- Die Abgabe in Cent für einen Parkvorgang: Satz der Gemeinde je Einheit mal Zahl der angefangenen Einheiten, wenn der Satz im Rahmen liegt und keine Befreiung besteht. Eine Befreiung, die eine Kennzeichnung verlangt, gilt nur bei gekennzeichnetem Fahrzeug. -/
def abgabe (l : Land) (jahr : Nat) (o : Ort) (f : Fahrzeug) (satz minuten : Nat) : Ergebnis :=
  match l with
  | .wien => .anderesModul
  | _ =>
    if f.mehrspurig = false then .nichtMehrspurig
    else
      match f.grund with
      | some b =>
        if befreit l b && (f.gekennzeichnet || !verlangtKennzeichnung b) then .befreit b else
          match rahmenFuer l jahr o f.grund with
          | none => .nichtGeregelt
          | some r => if imRahmen r satz then .betrag (satz * einheiten r.einheit minuten) else .satzUnzulaessig
      | none =>
        match rahmenFuer l jahr o none with
        | none => .nichtGeregelt
        | some r => if imRahmen r satz then .betrag (satz * einheiten r.einheit minuten) else .satzUnzulaessig

/-- Ein Pkw, mehrspurig, ohne Befreiung. -/
def pkw : Fahrzeug := ⟨true, none, false⟩

/-! ## Die Grenzen -/

/-- In Kurzparkzonen nennt kein gelesenes Landesgesetz einen Höchstsatz für die Gemeinde (Befund, Tabelle). -/
theorem kurzparkzone_ohne_grenze (l : Land) (jahr : Nat) (h : l ≠ .wien) :
    ∃ r, rahmen l jahr .kurzparkzone = some r ∧ r.max = none ∧ r.min = 0 := by
  cases l <;> first | exact ⟨_, rfl, rfl, rfl⟩ | exact absurd rfl h

/-- Kärnten: Der Höchstsatz von 0,90 Euro je halbe Stunde gilt außerhalb von Kurzparkzonen, in der Kurzparkzone ist jeder Satz zulässig. -/
theorem ktn_hoechstsatz :
    abgabe .kaernten 2027 .ausserhalb pkw 90 30 = .betrag 90 ∧ abgabe .kaernten 2027 .ausserhalb pkw 91 30 = .satzUnzulaessig ∧
    abgabe .kaernten 2027 .kurzparkzone pkw 300 30 = .betrag 300 := by decide

/-- Die Höchstsätze außerhalb von Kurzparkzonen: Niederösterreich 2 Euro je Stunde, Salzburg 0,70 Euro, Steiermark 1,60 Euro, Tirol 1,10 Euro je halbe Stunde; je ein Cent mehr ist unzulässig. -/
theorem aussen_hoechstsaetze :
    abgabe .niederoesterreich 2027 .ausserhalb pkw 200 60 = .betrag 200 ∧ abgabe .niederoesterreich 2027 .ausserhalb pkw 201 60 = .satzUnzulaessig ∧
    abgabe .salzburg 2027 .ausserhalb pkw 70 30 = .betrag 70 ∧ abgabe .salzburg 2027 .ausserhalb pkw 71 30 = .satzUnzulaessig ∧
    abgabe .steiermark 2027 .ausserhalb pkw 160 30 = .betrag 160 ∧ abgabe .steiermark 2027 .ausserhalb pkw 161 30 = .satzUnzulaessig ∧
    abgabe .tirol 2027 .ausserhalb pkw 110 30 = .betrag 110 ∧ abgabe .tirol 2027 .ausserhalb pkw 111 30 = .satzUnzulaessig := by decide

/-- Burgenland und Oberösterreich regeln nur Kurzparkzonen; außerhalb ist die Abgabe im Landesgesetz nicht geregelt. -/
theorem aussen_nicht_geregelt :
    abgabe .burgenland 2027 .ausserhalb pkw 100 30 = .nichtGeregelt ∧ abgabe .oberoesterreich 2027 .ausserhalb pkw 100 30 = .nichtGeregelt := by decide

/-- Vorarlberg: Außerhalb von Kurzparkzonen am 1. 1. 2025 mindestens 0,70 und höchstens 2 Euro, ab 1. 1. 2026 1 und 2,70 Euro je Stunde (die Übergangsbestimmung § 9 mit 0,90 und 2,50 Euro gilt nur für die Tage vom Inkrafttreten der Novelle im Dezember 2025 bis 31. 12. 2025 und ist im Jahresmodell nicht abgebildet). -/
theorem vbg_stichtag_2026 :
    abgabe .vorarlberg 2025 .ausserhalb pkw 70 60 = .betrag 70 ∧ abgabe .vorarlberg 2025 .ausserhalb pkw 201 60 = .satzUnzulaessig ∧
    abgabe .vorarlberg 2025 .ausserhalb pkw 69 60 = .satzUnzulaessig ∧
    abgabe .vorarlberg 2026 .ausserhalb pkw 90 60 = .satzUnzulaessig ∧ abgabe .vorarlberg 2026 .ausserhalb pkw 100 60 = .betrag 100 ∧
    abgabe .vorarlberg 2026 .ausserhalb pkw 270 60 = .betrag 270 ∧ abgabe .vorarlberg 2027 .ausserhalb pkw 271 60 = .satzUnzulaessig := by decide

/-- Vorarlberg: Die Beträge sind 2026 nicht niedriger als 2025 (Mindest- und Höchstsatz, Monotonie in der Fassung). -/
theorem vbg_beitraege_monoton :
    ∀ r1 r2, rahmen .vorarlberg 2025 .ausserhalb = some r1 → rahmen .vorarlberg 2026 .ausserhalb = some r2 →
      r1.min ≤ r2.min ∧ (∀ a b, r1.max = some a → r2.max = some b → a ≤ b) := by
  intro r1 r2 h1 h2
  simp [rahmen] at h1 h2
  subst h1; subst h2
  refine ⟨by decide, ?_⟩
  intro a b ha hb
  simp at ha hb
  omega

/-- Salzburg § 1 Abs 3 zweiter Satz: Die Tagespauschale darf das Zwölffache des Höchstsatzes je halbe Stunde nicht überschreiten (nur außerhalb von Kurzparkzonen; ohne Höchstsatz keine Grenze). -/
def sbgTagespauschaleHoechst (r : Rahmen) : Option Nat := r.max.map (12 * ·)

/-- Salzburg: Aus dem Höchstsatz von 0,70 Euro je halbe Stunde folgt eine Tagespauschale von höchstens 8,40 Euro (Rechnung mit `sbgTagespauschaleHoechst` auf dem Rahmen von `rahmen`; die Höchstgrenze der Pauschale ist damit ausgewiesen, nicht unabhängig geprüft). -/
theorem sbg_tagespauschale :
    ∃ r, rahmen .salzburg 2027 .ausserhalb = some r ∧ sbgTagespauschaleHoechst r = some 840 :=
  ⟨_, rfl, rfl⟩

/-- Oberösterreich: Für Fahrzeuge des Bundes und ähnlicher Halter (ausgenommen Pkw) gilt der Rahmen von 20 Cent bis 1 Euro je halbe Stunde (§ 3 Abs 1), weil § 5 sie nicht befreit: Ein Satz von 1,01 Euro oder 19 Cent ist für sie unzulässig, für andere Fahrzeuge in der Kurzparkzone nicht. -/
theorem ooe_bund_abgabe :
    abgabe .oberoesterreich 2027 .kurzparkzone ⟨true, some .gebietskoerperschaft, false⟩ 100 60 = .betrag 200 ∧
    abgabe .oberoesterreich 2027 .kurzparkzone ⟨true, some .gebietskoerperschaft, false⟩ 101 60 = .satzUnzulaessig ∧
    abgabe .oberoesterreich 2027 .kurzparkzone ⟨true, some .gebietskoerperschaft, false⟩ 19 60 = .satzUnzulaessig ∧
    abgabe .oberoesterreich 2027 .kurzparkzone pkw 101 60 = .betrag 202 := by decide

/-- Oberösterreich: Für Fahrzeuge des Bundes und ähnlicher Halter 20 Cent bis 1 Euro je halbe Stunde. -/
theorem ooe_bund_im_rahmen :
    imRahmen ooeBundRahmen 20 = true ∧ imRahmen ooeBundRahmen 19 = false ∧ imRahmen ooeBundRahmen 100 = true ∧ imRahmen ooeBundRahmen 101 = false := by decide

/-! ## Befreiungen -/

/-- Oberösterreich nimmt Fahrzeuge der Gebietskörperschaften nicht aus, die übrigen Länder (und die sechs anderen Gruppen auch in Oberösterreich) schon (Spannung zum FAG 2024, Befund). -/
theorem ooe_befreiung_abweichung :
    befreit .oberoesterreich .gebietskoerperschaft = false ∧ befreit .burgenland .gebietskoerperschaft = true ∧
    befreit .oberoesterreich .arzt = true ∧ befreit .oberoesterreich .behindertenausweis = true := by decide

/-- Wer befreit und richtig gekennzeichnet ist, zahlt nichts, was auch der Satz ist (nicht Wien, mehrspurig). -/
theorem befreit_zahlt_nichts (l : Land) (jahr : Nat) (o : Ort) (b : Befreiung) (satz minuten : Nat) (hl : l ≠ .wien)
    (hb : befreit l b = true) :
    abgabe l jahr o ⟨true, some b, true⟩ satz minuten = .befreit b := by
  cases l <;> simp_all [abgabe]

/-- Ohne Kennzeichnung gilt die Befreiung nicht (VwGH 16. 4. 2026, Ra 2023/16/0108): Das Fahrzeug mit Ausweis, der nicht gekennzeichnet ist, zahlt. -/
theorem ungekennzeichnet_zahlt :
    abgabe .oberoesterreich 2027 .kurzparkzone ⟨true, some .behindertenausweis, false⟩ 100 60 = .betrag 200 ∧
    abgabe .oberoesterreich 2027 .kurzparkzone ⟨true, some .behindertenausweis, true⟩ 100 60 = .befreit .behindertenausweis := by decide

/-- Die Kennzeichnung ist nur bei Ärzten, ambulantem Pflegedienst und Parkausweis nach § 29b verlangt: Ein Einsatzfahrzeug ist auch ohne Tafel befreit, ein Arzt ohne Tafel nicht. -/
theorem kennzeichnung_nur_wo_verlangt :
    abgabe .burgenland 2027 .kurzparkzone ⟨true, some .einsatz, false⟩ 100 60 = .befreit .einsatz ∧
    abgabe .burgenland 2027 .kurzparkzone ⟨true, some .ausEinsteigenLaden, false⟩ 100 60 = .befreit .ausEinsteigenLaden ∧
    abgabe .burgenland 2027 .kurzparkzone ⟨true, some .arzt, false⟩ 100 60 = .betrag 200 ∧
    abgabe .burgenland 2027 .kurzparkzone ⟨true, some .pflegedienst, false⟩ 100 60 = .betrag 200 := by decide

/-- Einspurige Fahrzeuge sind nicht abgabepflichtig. -/
theorem einspurig_nicht_pflichtig (l : Land) (jahr : Nat) (o : Ort) (g : Option Befreiung) (k : Bool) (satz m : Nat) (h : l ≠ .wien) :
    abgabe l jahr o ⟨false, g, k⟩ satz m = .nichtMehrspurig := by
  cases l <;> simp_all [abgabe]

/-! ## Die Rechnung -/

/-- Beispiele: 31 Minuten sind zwei angefangene halbe Stunden oder eine Stunde, 60 Minuten eine Stunde, 61 Minuten zwei. -/
theorem einheiten_beispiele :
    einheiten .halbeStunde 31 = 2 ∧ einheiten .halbeStunde 30 = 1 ∧ einheiten .halbeStunde 1 = 1 ∧ einheiten .halbeStunde 0 = 0 ∧
    einheiten .stunde 60 = 1 ∧ einheiten .stunde 61 = 2 := by decide

/-- Die angefangenen Einheiten wachsen mit der Parkdauer (Monotonie). -/
theorem einheiten_monoton (e : Einheit) {a b : Nat} (h : a ≤ b) : einheiten e a ≤ einheiten e b := by
  unfold einheiten
  exact Nat.div_le_div_right (by omega)

/-- Die Abgabe (Satz mal angefangene Einheiten) wächst mit der Parkdauer (Monotonie) bei gleichem Satz. -/
theorem betrag_monoton_dauer (e : Einheit) (satz : Nat) {a b : Nat} (h : a ≤ b) :
    satz * einheiten e a ≤ satz * einheiten e b :=
  Nat.mul_le_mul_left satz (einheiten_monoton e h)

/-- Die Abgabe wächst mit dem Satz der Gemeinde (Monotonie) bei gleicher Dauer. -/
theorem betrag_monoton_satz (e : Einheit) (m : Nat) {a b : Nat} (h : a ≤ b) :
    a * einheiten e m ≤ b * einheiten e m :=
  Nat.mul_le_mul_right (einheiten e m) h

/-- Beispiel: Zwei Stunden und eine Minute bei einem Satz von 1,20 Euro je angefangene halbe Stunde in einer Kurzparkzone in der Steiermark: fünf Einheiten, 6 Euro. -/
theorem beispiel_steiermark : abgabe .steiermark 2027 .kurzparkzone pkw 120 121 = .betrag 600 := by decide

end AustrianLawLean.GemeindeAbg.Parkabgabe
