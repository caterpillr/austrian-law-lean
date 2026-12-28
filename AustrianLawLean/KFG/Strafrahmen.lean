import AustrianLawLean.KFG.Strafen

/-!
# Die übrigen Absätze des § 134 KFG: Mindeststrafen, Sofortkassa, Tatort, Sicherheit, Fahrtunterbrechung, Verfall

Fassung: RIS, geltende Fassung am 28. Dezember 2026. KFG 1967 § 134 (`NOR40279612`, ab 1. Oktober 2026),
§ 135 Abs 51 (`NOR40279606`). Zum Vergleich die Fassung bis 30. September 2026 (`NOR40269383`, Stand
1. März 2026). Die Abfrage mit Datum 1. Juli 2027 liefert dieselbe Dokumentnummer wie heute.
`KFG/Strafen` modelliert die Absätze 1 (Höchststrafe, Rückfall), 2, 3c, 3d, 4 (Höhe, Vertreter) und 5;
hier stehen die restlichen.

Zitate:
* **§ 134 Abs 1 Satz 1 KFG** (Höchststrafe): „[…] zuwiderhandelt, begeht eine Verwaltungsübertretung
  und ist mit einer Geldstrafe bis zu 10 000 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe
  bis zu sechs Wochen zu bestrafen.“
* **§ 134 Abs 1b Satz 1 und 2 KFG:** „Die Verstöße gegen die Verordnungen (EG) Nr. 561/2006 und (EG)
  Nr. 165/2014 werden anhand des Anhanges III der Richtlinie 2006/22/EG, in der Fassung der
  delegierten Richtlinie (EU) 2024/846, ABl. Nr. L vom 31.5.2024, S 1, nach ihrer Schwere in vier
  Kategorien (schwerste Verstöße – sehr schwere Verstöße – schwere Verstöße – geringfügige Verstöße)
  aufgeteilt. Die Höhe der Geldstrafe ist nach der Schwere des Verstoßes zu bemessen und hat im Falle
  eines schweren Verstoßes nicht weniger als 200 Euro, im Falle eines sehr schweren Verstoßes nicht
  weniger als 300 Euro und im Falle eines schwersten Verstoßes nicht weniger als 400 Euro zu
  betragen.“
* **§ 134 Abs 1c Satz 1 und 3 KFG:** „Wer als Hersteller oder als gemäß § 29 Abs. 2 in Österreich
  Bevollmächtigter des Herstellers 1. die in unmittelbar anwendbaren Vorschriften der Europäischen
  Union betreffend Betriebserlaubnis für Fahrzeuge genannten Verstöße begangen hat oder 2. […] ist mit
  einer Geldstrafe bis zu 10 000 Euro zu bestrafen.“ und „Betreffen die Verstöße mehrere Fahrzeuge, so
  bezieht sich die Strafdrohung auf jedes einzelne Fahrzeug.“
* **§ 134 Abs 3 KFG** (gekürzt): „Bei Übertretungen des § 4 Abs. 7a und § 101 Abs. 1 lit. a kann § 50 des
  Verwaltungsstrafgesetzes 1991 – VStG, BGBl. Nr. 52/1991, mit der Maßgabe angewendet werden, dass
  Geldstrafen bis 210 Euro sofort eingehoben werden. Wer Verwaltungsübertretungen nach § 102 Abs. 3
  vierter Satz in Verbindung mit § 102 Abs. 3c oder § 102 Abs. 4 im Hinblick auf ungebührliche
  Lärmerregung durch gesteuerte Fehlzündungen oder Geräusche durch schlagartiges Abblasen von
  Überdruck im Ansaugsystem begeht, ist mit einer Geldstrafe von 300 bis 10 000 Euro, im Fall ihrer
  Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden bis zu sechs Wochen, zu bestrafen. Weiters
  kann bei den genannten Übertretungen § 50 des Verwaltungsstrafgesetzes 1991 – VStG, BGBl. Nr.
  52/1991, mit der Maßgabe angewendet werden, dass Geldstrafen von 300 Euro sofort eingehoben
  werden.“
* **§ 134 Abs 3a Satz 2 KFG** (gekürzt): „Dabei gilt der Ort der Aushändigung des im Fahrtschreiber oder
  im Kontrollgerät eingelegten Schaublattes gemäß § 102 Abs. 1a oder der Aushändigung des Ausdruckes
  gemäß § 102a oder der Kontrolle der Aufzeichnungen des digitalen Kontrollgerätes als Ort der
  Begehung der Übertretung, wenn 1. die Übertretung mit dem Fahrtschreiber oder mit dem Kontrollgerät
  festgestellt wurde und 2. aus dem Schaublatt oder aus dem Ausdruck oder der Aufzeichnung des
  digitalen Kontrollgerätes ersichtlich ist, dass sie nicht früher als zwei Stunden vor seiner
  Aushändigung oder Kontrolle begangen wurde; wurden in dieser Zeit mehrere derartige Übertretungen
  begangen, so sind sie als eine Übertretung zu ahnden.“
* **§ 134 Abs 3b Satz 2 und 3 KFG:** „Im Falle einer abschnittsbezogenen Geschwindigkeitsüberwachung
  gemäß § 98a StVO gilt die Messstrecke als Ort der Begehung der Übertretung. Wurden dabei auf der
  Messstrecke im Messzeitraum mehrere Geschwindigkeitsübertretungen begangen, so gelten diese als eine
  Übertretung.“
* **§ 134 Abs 4 Satz 1 KFG, geltende Fassung:** „Beim Verdacht einer Übertretung der Vorschriften
  dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen kann im Sinne
  des § 37a VStG als vorläufige Sicherheit ein Betrag bis 6 500 Euro festgesetzt werden.“ Die Fassung
  bis 30. September 2026 (`NOR40269383`) lautete: „[…] als vorläufige Sicherheit ein Betrag bis 2 180
  Euro festgesetzt werden.“
* **§ 135 Abs 51 Z 3 KFG:** „§ 102 Abs. 5, § 123 Abs. 2a und § 134 Abs. 4 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 79/2026 treten mit 1. Oktober 2026 in Kraft“.
* **§ 134 Abs 4a Satz 1 KFG:** „Die Organe der öffentlichen Sicherheit oder der Straßenaufsicht können
  die Unterbrechung der Fahrt anordnen und ihre Fortsetzung durch geeignete Vorkehrungen (Abnahme der
  Fahrzeugschlüssel und der Fahrzeugpapiere, Anbringung technischer Sperren am Fahrzeug, Abstellung an
  geeignetem Ort u. dgl.) verhindern, solange die gemäß Abs. 4 festgesetzte vorläufige Sicherheit oder
  ein Kostenersatz gemäß §§ 58 Abs. 4, 101 Abs. 7 oder 102 Abs. 12 nicht geleistet wird.“
* **§ 134 Abs 4b Satz 1 KFG:** „Wird die Unterbrechung der Fahrt gemäß Abs. 4a nicht innerhalb von 72
  Stunden aufgehoben, so kann die Behörde das Kraftfahrzeug als Sicherheit beschlagnahmen.“
* **§ 134 Abs 6 bis 8 KFG:** „(6) Kraftstoffe im Sinne des § 11 Abs. 3, die einer Verordnung gemäß § 26a
  Abs. 2 lit. c nicht entsprechen, sind für verfallen zu erklären, wenn nicht auf andere Weise
  sichergestellt werden kann, daß diese Kraftstoffe in ihrer nicht gesetzlichen Beschaffenheit nicht
  zum Verbraucher gelangen. (7) Wird eine Manipulation an einem Kontrollgerät festgestellt, so sind die
  Manipulationseinrichtungen für verfallen zu erklären. (8) In § 98a angeführte Radar- oder Laserblocker
  oder deren Gerätekomponenten, die an oder in Fahrzeugen entdeckt werden, sind für verfallen zu
  erklären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §134 Abs4" --gericht Vwgh --text` (2 Treffer), `"Abs3"` (1),
`"Abs3a"` (2), `"Abs1b"` (10, die zehn neuesten gelesen). Wortlaut:
* VwGH Ra 2016/02/0139 (18. Mai 2018, `ECLI:AT:VWGH:2018:RA2016020139.L02`): »Nach den Materialien zum
  Güterbeförderungsgesetz (ErläutRV 506 BlgNR 18. GP 6) und zum BStMG 2002 (ErläutRV 1139 BlgNR 21. GP
  23f) soll allein die Möglichkeit der Verfügung der Unterbrechung der Weiterfahrt generalpräventive
  Wirkung gegen dort genannte Verstöße erzielen und es soll die Fahrtunterbrechung Lenker sowie
  Zulassungsbesitzer doch noch zur Leistung der vorläufigen Sicherheit bewegen. Einer zusätzlichen
  Beschlagnahme nach § 134 Abs. 4b KFG 1967 oder des Verfalls nach § 37 Abs. 5 iVm § 17 VStG bedarf es
  dazu noch nicht.« Das ist eine Auslegung des Zwecks, keine Änderung des Wortlauts; das Modell bildet
  nur Voraussetzungen ab, nicht die Verhältnismäßigkeit.
* VwGH Ra 2022/02/0005 (16. Oktober 2024, `ECLI:AT:VWGH:2024:RA2022020005.L04`): Übertretungen von Art 34 Abs 1 (Schaublatt über 24 Stunden ohne Datenverlust) und Abs 6 der VO (EU) Nr. 165/2014 »sind
  im Anhang III der Richtlinie 2006/22/EG […] nicht enthalten, sodass der Strafrahmen nicht von der im
  genannten im Anhang III vorgenommenen Kategorisierung nach der Schwere der Übertretung abhängt und §
  134 Abs. 1b KFG 1967 nicht als Strafsanktionsnorm anzuwenden ist.« Das folgt dem Wortlaut („anhand
  des Anhanges III“) und wird als Ausgang `nichtEingestuft` abgebildet.
* VwGH Ra 2022/02/0085 (15. März 2024, `ECLI:AT:VWGH:2024:RA2022020085.L02`): »§ 134 Abs. 3a KFG 1967
  hingegen legt fest, wie eine Überschreitung einer ziffernmäßig festgesetzten Höchstgeschwindigkeit
  festgestellt werden kann und welcher Ort dabei als Ort der Begehung der Übertretung gelten kann.«
  Die Strafsanktionsnorm bleibt Abs 1.

## Befunde

* **Mindeststrafen bei Fahrzeitverstößen (`mindeststrafe_beispiele`, `mindeststrafe_monoton`):** 200, 300
  und 400 Euro bei schweren, sehr schweren und schwersten Verstößen; die Mindeststrafe liegt nie über der
  Höchststrafe von 10 000 Euro; je schwerer, desto nie niedriger. Bei geringfügigen und bei nicht
  eingestuften Verstößen gibt es keine Mindeststrafe aus Abs 1b, dort gelten die 7 Euro des § 13 VStG.
  Bei starken Milderungsgründen genügt die Hälfte (§ 20 VStG).
* **Sofortkassa über der Grenze des VStG (`sofortkassa_ueber_vstg_grenze`):** Bis 210 Euro (Abs 3, § 4
  Abs 7a und § 101 Abs 1 lit a) und genau 300 Euro bei den Fehlzündungen; die allgemeine Grenze des § 50
  VStG ist 90 Euro.
* **Der Betrag der vorläufigen Sicherheit stieg am 1. Oktober 2026 von 2 180 auf 6 500 Euro
  (`sicherheit_novelle`):** Der Höchstbetrag ist nie sinkend mit der Zeit; am 30. September 2026 galt
  noch 2 180 Euro, am 1. Oktober 6 500 Euro (BGBl. I Nr. 79/2026, § 135 Abs 51 Z 3).
* **Mehrere Übertretungen zählen als eine (`zusammenfassung_beispiele`):** Auf der Messstrecke einer
  Abschnittskontrolle und bei der Aufzeichnung des Kontrollgerätes innerhalb von zwei Stunden zählen
  mehrere Übertretungen als eine, nie als mehr als eine.
* **Beschlagnahme erst nach 72 Stunden Unterbrechung (`fahrtunterbrechung_beispiele`):** Die Fahrt darf
  unterbrochen werden, solange die festgesetzte Sicherheit nicht geleistet ist; das Fahrzeug darf erst
  beschlagnahmt werden, wenn die Unterbrechung nach 72 Stunden noch nicht aufgehoben ist.
* **Verfall (`verfall_beispiele`):** Manipulationseinrichtungen und Radarblocker sind immer zu
  verfallen zu erklären; Kraftstoffe nur, wenn nicht auf andere Weise sichergestellt ist, dass sie nicht
  zum Verbraucher gelangen.
* **Hersteller (`hersteller_je_fahrzeug`):** Die Höchststrafe von 10 000 Euro bezieht sich auf jedes
  einzelne Fahrzeug; bei drei Fahrzeugen sind es bis zu 30 000 Euro Strafdrohung insgesamt (die
  Kumulation ist damit nur genannt, nicht ausgesprochen).

**Annahmen:** (1) Beträge in ganzen Euro. (2) Die 72 Stunden zählt das Modell als volle Stunden seit der
Anordnung, die Beschlagnahme ist ab der 73. Stunde möglich. (3) Zwei Stunden ab Aushändigung werden als
120 Minuten gezählt (`nicht früher als zwei Stunden` heißt: höchstens 120 Minuten davor). (4) Die
Einstufung nach Anhang III der Richtlinie wird als Parameter übernommen. (5) Nach Abs 1a muss der Lenker die Strafe im Ausland
selbst nachweisen. Ob das genügt, wenn das EU-Recht eine zweite Strafe für dieselbe Tat verbietet (Art 50 der Grundrechtecharta,
Art 54 des Schengener Durchführungsübereinkommens), prüft das Modell nicht.

## Nicht modelliert

* Die Tatbestände selbst (Lenk- und Ruhezeiten, Kontrollgerät, Verordnung (EG) Nr. 561/2006, (EU) Nr.
  165/2014, AETR), Anhang III der Richtlinie 2006/22/EG, Abs 3c und 3d (siehe `KFG/Strafen`), Abs 4 Satz 2 und 3 (Beschlagnahme nach § 37a
  VStG; Lenker als Vertreter siehe `KFG/Strafen`).
* Der Kostenersatz nach §§ 58 Abs 4, 101 Abs 7, 102 Abs 12, Verhältnismäßigkeit (Abs 4a Satz 2), der
  Verfall im Verfahren, Strafbemessung, Verjährung und Kumulation.

* @nicht-modelliert 10011384/p134/abs1a/s1/satz2: Tatort ist der Ort der Kontrolle in Österreich.
* @nicht-modelliert 10011384/p134/abs1c/z2: Hersteller müssen den Prüfstellen technische Angaben liefern.
* @nicht-modelliert 10011384/p134/abs1c/s1/satz2: Auch der Versuch ist strafbar.
* @nicht-modelliert 10011384/p134/abs1d: Falsche Kennzeichnung von Reifen kostet bis 10 000 Euro.
* @nicht-modelliert 10011384/p134/abs3a/satz1: Aufzeichnungen des Fahrtschreibers sind Beweise für zu hohes Tempo.
* @nicht-modelliert 10011384/p134/abs3a/z2/satz2: § 2 Abs 1 VStG bleibt unberührt.
* @nicht-modelliert 10011384/p134/abs3b/satz1: Messungen nach der StVO zählen auch für das Tempo nach dem KFG.
* @nicht-modelliert 10011384/p134/abs3b/satz2: Tatort der Abschnittskontrolle ist die Messstrecke.
* @nicht-modelliert 10011384/p134/abs3b/satz4: Zuständig ist die Behörde am Ende der Messstrecke.
* @nicht-modelliert 10011384/p134/abs4a/satz2: Schonung der Person und Verhältnismäßigkeit.
* @nicht-modelliert 10011384/p134/abs4b/satz2: Verfahren nach § 37 VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 134 Abs 1 bis 8, § 135 Abs 51 KFG | `lenkzeit_im_ausland`, `mindeststrafe_monoton`, `sofortkassa_ueber_vstg_grenze`, `sicherheit_novelle`, `sicherheit_beendet_alles`

namespace AustrianLawLean.KFG.Strafrahmen

open AustrianLawLean.AVG.Fristen AustrianLawLean.KFG.Strafen AustrianLawLean.VStG

/-! ## Mindeststrafen bei Fahrzeitverstößen (Abs 1b) -/

/-- Die Schwere eines Verstoßes gegen die Verordnungen (EG) Nr. 561/2006 und (EU) Nr. 165/2014 nach Anhang
    III der Richtlinie 2006/22/EG. -/
inductive Schwere where
  /-- Im Anhang III nicht enthalten (VwGH Ra 2022/02/0005): Abs 1b ist nicht anzuwenden. -/
  | nichtEingestuft
  /-- Geringfügiger Verstoß. -/
  | geringfuegig
  /-- Schwerer Verstoß. -/
  | schwer
  /-- Sehr schwerer Verstoß. -/
  | sehrSchwer
  /-- Schwerster Verstoß. -/
  | schwerst
  deriving DecidableEq, Repr

/-- § 134 Abs 1b Satz 2 KFG: Mindeststrafe in Euro. Für geringfügige und nicht eingestufte Verstöße nennt
    Abs 1b keine (0 heißt: keine Mindeststrafe aus Abs 1b).
    * @key 10011384/p134/abs1b/satz1
    * @key 10011384/p134/abs1b/satz2
    * @key 10011384/p134/abs1b/satz3
    * @key 10011384/p134/abs1b/satz4 -/
def mindeststrafeEuro : Schwere → Nat
  | .nichtEingestuft => 0
  | .geringfuegig => 0
  | .schwer => 200
  | .sehrSchwer => 300
  | .schwerst => 400

/-- Rang der Schwere, zum Vergleichen. -/
def Schwere.rang : Schwere → Nat
  | .nichtEingestuft => 0
  | .geringfuegig => 1
  | .schwer => 2
  | .sehrSchwer => 3
  | .schwerst => 4

/-- § 134 Abs 1 Satz 1 und Abs 1b KFG mit §§ 13 und 20 VStG: Liegt die Geldstrafe im Rahmen? Mindestens die Mindeststrafe der
    Schwere, höchstens 10 000 Euro. `starkMildernd`: Die Milderungsgründe überwiegen beträchtlich, oder der Beschuldigte ist
    Jugendlicher; dann genügt die Hälfte (§ 20 VStG). Unter 7 Euro geht es nie (§ 13 VStG, außer bei Organstrafverfügungen). -/
def strafeImRahmen (s : Schwere) (starkMildernd : Bool) (euro : Nat) : Bool :=
  decide (max 7 (if starkMildernd then mindeststrafeEuro s / 2 else mindeststrafeEuro s) ≤ euro) && geldstrafeImRahmen euro

/-- Beispiele: alle Ausgänge der Funktion; 199 Euro sind bei einem schweren Verstoß zu wenig, 200 genug;
    bei starken Milderungsgründen genügen 100. 10 001 Euro sind zu viel, 6 Euro immer zu wenig. -/
theorem mindeststrafe_beispiele :
    strafeImRahmen .schwer false 200 = true ∧ strafeImRahmen .schwer false 199 = false ∧
    strafeImRahmen .schwer true 100 = true ∧ strafeImRahmen .schwer true 99 = false ∧
    strafeImRahmen .sehrSchwer false 300 = true ∧ strafeImRahmen .sehrSchwer false 299 = false ∧
    strafeImRahmen .schwerst false 400 = true ∧ strafeImRahmen .schwerst false 399 = false ∧
    strafeImRahmen .geringfuegig false 7 = true ∧ strafeImRahmen .geringfuegig false 6 = false ∧
    strafeImRahmen .nichtEingestuft true 7 = true ∧ strafeImRahmen .nichtEingestuft true 6 = false ∧
    strafeImRahmen .schwerst false 10000 = true ∧ strafeImRahmen .schwerst false 10001 = false := by
  decide

/-- Befund: Je schwerer der Verstoß, desto nie niedriger die Mindeststrafe. -/
theorem mindeststrafe_monoton (a b : Schwere) (h : a.rang ≤ b.rang) :
    mindeststrafeEuro a ≤ mindeststrafeEuro b := by
  cases a <;> cases b <;> simp_all [Schwere.rang, mindeststrafeEuro]

/-- Befund: Jede Mindeststrafe liegt unter der Höchststrafe (die Strafrahmen sind nicht leer). -/
theorem mindeststrafe_unter_hoechststrafe (s : Schwere) : mindeststrafeEuro s ≤ hoechststrafeEuro := by
  cases s <;> decide

/-! ## Taten von Lkw- und Buslenkern im Ausland (Abs 1a) -/

/-- Die Regeln, bei denen auch eine Tat im Ausland zählt. Andere Regeln der Verordnung 561/2006 und des AETR, etwa die Pflichten
    des Unternehmens, nennt Abs 1a nicht. -/
inductive Fahrpersonalregel where
  /-- Z 1: Lenkzeiten, Pausen und Ruhezeiten nach Art 5 bis 9 und Art 10 Abs 4 der VO (EG) 561/2006. -/
  | lenkzeitenEu
  /-- Z 2: Fahrtschreiber nach der VO (EU) 165/2014. -/
  | fahrtschreiberEu
  /-- Z 3: Art 5 bis 8 des AETR, des Übereinkommens mit Staaten außerhalb der EU. -/
  | aetr
  /-- Z 4: Lenkzeiten nach dem Abkommen der EU mit dem Vereinigten Königreich. -/
  | abkommenVereinigtesKoenigreich
  /-- Keine davon. -/
  | andere
  deriving DecidableEq, Repr

/-- Nennt Abs 1a diese Regel?
    * @key 10011384/p134/abs1a/z1
    * @key 10011384/p134/abs1a/z2
    * @key 10011384/p134/abs1a/z3
    * @key 10011384/p134/abs1a/z4 -/
def Fahrpersonalregel.genannt : Fahrpersonalregel → Bool
  | .andere => false
  | _ => true

/-- § 134 Abs 1a KFG: Wird ein Verstoß gegen diese Regel in Österreich bestraft, obwohl er im Ausland begangen
    wurde? `imGeltungsbereich`: auf einer Strecke, für die diese Regeln gelten. Nicht, wenn der Verstoß in
    Österreich nicht mehr andauert und der Lenker nachweist, dass er dafür schon im Ausland bestraft wurde.
    * @key 10011384/p134/abs1a/satz1
    * @key 10011384/p134/abs1a/s1/satz1
    * @key 10011384/p134/abs1a/s1/satz3 -/
def auslandstatBestraft (regel : Fahrpersonalregel) (imGeltungsbereich dauertAn auslandsstrafeNachgewiesen : Bool) : Bool :=
  regel.genannt && imGeltungsbereich && (dauertAn || !auslandsstrafeNachgewiesen)

/-- Beispiele: Zu lange Lenkzeit im Ausland wird auch in Österreich bestraft, außer sie ist vorbei und im
    Ausland schon bestraft. Für andere Verstöße gilt Abs 1a nicht. -/
theorem lenkzeit_im_ausland :
    [Fahrpersonalregel.lenkzeitenEu, .fahrtschreiberEu, .aetr, .abkommenVereinigtesKoenigreich].all (fun r => auslandstatBestraft r true false false) = true ∧
    auslandstatBestraft .lenkzeitenEu true false true = false ∧ auslandstatBestraft .lenkzeitenEu true true true = true ∧
    auslandstatBestraft .lenkzeitenEu false true false = false ∧ auslandstatBestraft .andere true true false = false := by
  decide

/-! ## Sofortkassa (Abs 3) -/

/-- Die Übertretungen, für die Abs 3 etwas bestimmt. -/
inductive Delikt where
  /-- Übertretung des § 4 Abs 7a (zu schwere oder zu lange Kombination aus Fahrzeug und Anhänger). -/
  | par4Abs7a
  /-- Übertretung des § 101 Abs 1 lit a (Überladung). -/
  | par101Abs1litA
  /-- § 102 Abs 3 vierter Satz mit Abs 3c oder Abs 4: ungebührliche Lärmerregung durch gesteuerte
      Fehlzündungen oder schlagartiges Abblasen von Überdruck. -/
  | fehlzuendung
  deriving DecidableEq, Repr

/-- § 134 Abs 3 KFG: Strafrahmen (von, bis) in Euro. Bei den Fehlzündungen 300 bis 10 000 Euro, sonst der
    allgemeine Rahmen des Abs 1.
    * @key 10011384/p134/abs3/satz2 -/
def rahmen : Delikt → Nat × Nat
  | .par4Abs7a => (0, 10000)
  | .par101Abs1litA => (0, 10000)
  | .fehlzuendung => (300, 10000)

/-- § 134 Abs 3 KFG: Kann die Geldstrafe sofort eingehoben werden (§ 50 VStG)? Bei § 4 Abs 7a und § 101
    Abs 1 lit a bis 210 Euro, bei den Fehlzündungen genau 300 Euro.
    * @key 10011384/p134/abs3/satz1
    * @key 10011384/p134/abs3/satz3 -/
def sofortkassaMoeglich (d : Delikt) (euro : Nat) : Bool :=
  match d with
  | .par4Abs7a => decide (euro ≤ 210)
  | .par101Abs1litA => decide (euro ≤ 210)
  | .fehlzuendung => decide (euro = 300)

/-- Beispiele: alle Ausgänge. -/
theorem sofortkassa_beispiele :
    sofortkassaMoeglich .par4Abs7a 210 = true ∧ sofortkassaMoeglich .par4Abs7a 211 = false ∧
    sofortkassaMoeglich .par101Abs1litA 210 = true ∧ sofortkassaMoeglich .par101Abs1litA 211 = false ∧
    sofortkassaMoeglich .fehlzuendung 300 = true ∧ sofortkassaMoeglich .fehlzuendung 299 = false ∧
    rahmen .fehlzuendung = (300, 10000) ∧ rahmen .par4Abs7a = (0, 10000) ∧ rahmen .par101Abs1litA = (0, 10000) := by
  decide

/-- Befund: Die Sofortkassa nach Abs 3 geht über die allgemeine Grenze der Organstrafverfügung von 90
    Euro (§ 50 Abs 1 VStG) hinaus, bleibt aber im Strafrahmen. -/
theorem sofortkassa_ueber_vstg_grenze :
    Strafverfahren.hoechstbetrag .organstrafverfuegung = some 90 ∧
    sofortkassaMoeglich .par4Abs7a 210 = true ∧ 90 < 210 ∧
    (rahmen .par4Abs7a).2 = hoechststrafeEuro ∧
    (∀ e, sofortkassaMoeglich .fehlzuendung e = true → (rahmen .fehlzuendung).1 ≤ e ∧
      e ≤ (rahmen .fehlzuendung).2) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro e h
  simp only [sofortkassaMoeglich, decide_eq_true_eq] at h
  simp [rahmen, h]

/-! ## Tatort und Zusammenfassung (Abs 3a, 3b) -/

/-- § 134 Abs 3a Satz 2 KFG: Gilt der Ort der Aushändigung des Schaublattes oder der Kontrolle als Tatort?
    Wenn die Übertretung mit dem Kontrollgerät festgestellt wurde und nicht früher als zwei Stunden (120
    Minuten) vor der Aushändigung oder Kontrolle begangen wurde.
    * @key 10011384/p134/abs3a/satz2
    * @key 10011384/p134/abs3a/z1
    * @key 10011384/p134/abs3a/z2/satz1 -/
def tatortAushaendigung (mitKontrollgeraetFestgestellt : Bool) (minutenVorAushaendigung : Nat) : Bool :=
  mitKontrollgeraetFestgestellt && decide (minutenVorAushaendigung ≤ 120)

/-- § 134 Abs 3a Satz 2 und Abs 3b Satz 3 KFG: Mehrere derartige Übertretungen in dieser Zeit (bzw. auf
    der Messstrecke im Messzeitraum) sind als eine zu ahnden.
    * @key 10011384/p134/abs3a/z2/satz1
    * @key 10011384/p134/abs3b/satz3 -/
def zuAhndende (anzahl : Nat) : Nat := min anzahl 1

/-- Beispiele: Eine Übertretung vor 119 oder 120 Minuten: Ort der Aushändigung; vor 121 nicht; ohne
    Kontrollgerät nicht. Drei Übertretungen sind eine, keine bleibt keine. -/
theorem zusammenfassung_beispiele :
    tatortAushaendigung true 120 = true ∧ tatortAushaendigung true 121 = false ∧
    tatortAushaendigung false 10 = false ∧
    zuAhndende 3 = 1 ∧ zuAhndende 1 = 1 ∧ zuAhndende 0 = 0 := by
  decide

/-- Befund: Es wird nie mehr als eine Übertretung geahndet, und jede Übertretung wird mindestens als eine
    geahndet. -/
theorem zusammenfassung_hoechstens_eine (n : Nat) :
    zuAhndende n ≤ 1 ∧ (1 ≤ n → zuAhndende n = 1) := by
  unfold zuAhndende
  omega

/-! ## Vorläufige Sicherheit nach den Fassungen (Abs 4) -/

/-- § 134 Abs 4 Satz 1 KFG nach BGBl. I Nr. 79/2026 (§ 135 Abs 51 Z 3): Höchstbetrag der vorläufigen
    Sicherheit in Euro an einem Tag. Bis 30. September 2026 2 180 Euro, ab 1. Oktober 2026 6 500 Euro. -/
def sicherheitHoechstEuroAm (tag : Tag) : Nat :=
  if tag < tagNr 2026 10 1 then 2180 else 6500

/-- Befund: Der Höchstbetrag stieg am 1. Oktober 2026 und stimmt ab dann mit dem Modell
    `KFG/Strafen.sicherheitHoechstEuro` überein; er sinkt nie mit der Zeit. -/
theorem sicherheit_novelle :
    sicherheitHoechstEuroAm (tagNr 2026 9 30) = 2180 ∧ sicherheitHoechstEuroAm (tagNr 2026 10 1) = 6500 ∧
    sicherheitHoechstEuroAm (tagNr 2026 12 6) = sicherheitHoechstEuro ∧
    (∀ a b, a ≤ b → sicherheitHoechstEuroAm a ≤ sicherheitHoechstEuroAm b) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro a b hab
  simp only [sicherheitHoechstEuroAm]
  by_cases h1 : a < tagNr 2026 10 1
  · by_cases h2 : b < tagNr 2026 10 1
    · simp [h1, h2]
    · simp [h1, h2]
  · have h2 : ¬ b < tagNr 2026 10 1 := fun h => h1 (Nat.lt_of_le_of_lt hab h)
    simp [h1, h2]

/-! ## Fahrtunterbrechung und Beschlagnahme (Abs 4a, 4b) -/

/-- § 134 Abs 4a KFG: Darf die Fortsetzung der Fahrt verhindert werden? Solange die festgesetzte
    vorläufige Sicherheit (oder der Kostenersatz) nicht geleistet ist.
    * @key 10011384/p134/abs4a/satz1 -/
def fortsetzungVerhindern (sicherheitFestgesetzt geleistet : Bool) : Bool :=
  sicherheitFestgesetzt && !geleistet

/-- § 134 Abs 4b KFG: Darf die Behörde das Fahrzeug als Sicherheit beschlagnahmen? Wenn die Unterbrechung
    nicht innerhalb von 72 Stunden aufgehoben wurde (hier: sie dauert nach so vielen Stunden noch an).
    * @key 10011384/p134/abs4b/satz1 -/
def beschlagnahmeMoeglich (stundenUnterbrochen : Nat) (nochUnterbrochen : Bool) : Bool :=
  nochUnterbrochen && decide (72 < stundenUnterbrochen)

/-- Beispiele: alle Ausgänge. -/
theorem fahrtunterbrechung_beispiele :
    fortsetzungVerhindern true false = true ∧ fortsetzungVerhindern true true = false ∧
    fortsetzungVerhindern false false = false ∧
    beschlagnahmeMoeglich 73 true = true ∧ beschlagnahmeMoeglich 72 true = false ∧
    beschlagnahmeMoeglich 100 false = false := by
  decide

/-- Befund: Wird die Sicherheit geleistet, endet die Unterbrechung und es gibt keine Beschlagnahme. -/
theorem sicherheit_beendet_alles (stunden : Nat) :
    fortsetzungVerhindern true true = false ∧ beschlagnahmeMoeglich stunden false = false := by
  simp [fortsetzungVerhindern, beschlagnahmeMoeglich]

/-! ## Verfall (Abs 6 bis 8) -/

/-- Gegenstände, deren Verfall § 134 Abs 6 bis 8 nennt. -/
inductive Gegenstand where
  /-- Abs 6: Kraftstoffe, die einer Verordnung nach § 26a Abs 2 lit c nicht entsprechen. -/
  | kraftstoff
  /-- Abs 7: Manipulationseinrichtungen am Kontrollgerät. -/
  | manipulationseinrichtung
  /-- Abs 8: Radar- oder Laserblocker und Komponenten. -/
  | radarblocker
  deriving DecidableEq, Repr

/-- § 134 Abs 6 bis 8 KFG: Ist der Gegenstand für verfallen zu erklären? Kraftstoffe nur, wenn nicht auf
    andere Weise sichergestellt werden kann, dass sie nicht zum Verbraucher gelangen; die anderen immer.
    * @key 10011384/p134/abs6
    * @key 10011384/p134/abs7
    * @key 10011384/p134/abs8 -/
def verfallen (g : Gegenstand) (andereWeiseSichergestellt : Bool) : Bool :=
  match g with
  | .kraftstoff => !andereWeiseSichergestellt
  | .manipulationseinrichtung => true
  | .radarblocker => true

/-- Beispiele: alle Ausgänge. -/
theorem verfall_beispiele :
    verfallen .kraftstoff false = true ∧ verfallen .kraftstoff true = false ∧
    verfallen .manipulationseinrichtung true = true ∧ verfallen .radarblocker false = true := by
  decide

/-! ## Hersteller (Abs 1c) -/

/-- § 134 Abs 1c Satz 3 KFG: Die Strafdrohung (10 000 Euro) bezieht sich auf jedes einzelne Fahrzeug; die
    Summe der Höchststrafen bei so vielen Fahrzeugen.
    * @key 10011384/p134/abs1c/satz1
    * @key 10011384/p134/abs1c/z1
    * @key 10011384/p134/abs1c/s1/satz1
    * @key 10011384/p134/abs1c/s1/satz3 -/
def herstellerHoechstEuro (fahrzeuge : Nat) : Nat := hoechststrafeEuro * fahrzeuge

/-- Befund: Bei drei Fahrzeugen 30 000 Euro Strafdrohung insgesamt; mehr Fahrzeuge erhöhen sie nie
    weniger. -/
theorem hersteller_je_fahrzeug :
    herstellerHoechstEuro 3 = 30000 ∧ herstellerHoechstEuro 0 = 0 ∧
    (∀ a b, a ≤ b → herstellerHoechstEuro a ≤ herstellerHoechstEuro b) := by
  refine ⟨by decide, by decide, ?_⟩
  intro a b h
  simp only [herstellerHoechstEuro]
  exact Nat.mul_le_mul_left _ h

end AustrianLawLean.KFG.Strafrahmen
