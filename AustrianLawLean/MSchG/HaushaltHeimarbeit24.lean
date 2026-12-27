import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Aufloesung
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Mutterschutzgesetz 1979: Privathaushalt und Heimarbeit (§§ 24, 25, 27, 31)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 24 (`NOR40052575`), § 25 (`NOR40192221`), § 27 (`NOR12110941`), § 31 (`NOR40052577`). §§ 26, 28 bis 30 und 32 sind
aufgehoben.

Zitate:
* **§ 24 MSchG 1979:**
  * § 24: „Die Abschnitte 2 bis 7 gelten mit den in den §§ 25 und 27 enthaltenen Abweichungen für Dienstnehmerinnen, die unter das Hausgehilfen- und Hausangestelltengesetz, BGBl. Nr. 235/1962, fallen, in privaten Haushalten beschäftigt und in die Hausgemeinschaft des Dienstgebers aufgenommen sind.“
* **§ 25 MSchG 1979:**
  * § 25 Satz 1: „Die §§ 7 (Verbot der Sonn- und Feiertagsarbeit) und 16 (Dienst/Werkswohnung) sind nicht anzuwenden.“
  * § 25 Satz 2: „Die §§ 15 bis 15d, 15m und § 15q (Karenz) gelten unter der Voraussetzung, dass für die Dauer der Karenz die Hausgemeinschaft aufgelöst wird.“
* **§ 27 MSchG 1979:**
  * § 27 Satz 1: „Die Zustimmung zur Kündigung ist abweichend von § 10 Abs. 3 nur dann zu erteilen, wenn der Dienstgeber wegen Änderung seiner wirtschaftlichen Verhältnisse nicht in der Lage ist, eine Arbeitskraft im Haushalt zu beschäftigen, oder der Grund, der für ihre Beschäftigung maßgebend war, weggefallen ist, oder wenn sich die Dienstnehmerin in der Tagsatzung zur mündlichen Streitverhandlung nach Rechtsbelehrung der Parteien durch den Vorsitzenden über den Kündigungsschutz nach diesem Bundesgesetz mit der Kündigung einverstanden erklärt.“
  * § 27 Satz 2: „Eine entgegen diesen Vorschriften ausgesprochene Kündigung ist rechtsunwirksam.“
* **§ 31 MSchG 1979:**
  * § 31 Abs 1: „Die Abschnitte 2 bis 7 gelten für Heimarbeiterinnen mit den in den Abs. 2 und 3 enthaltenen Abweichungen hinsichtlich ihrer Beschäftigung mit Heimarbeit.“
  * § 31 Abs 2 Satz 1: „Die §§ 6 bis 8 gelten mit der Maßgabe, daß auf einen Ausgabe- und Abrechnungsnachweis keine größere Arbeitsmenge ausgegeben werden darf, als durch eine vollwertige Arbeitskraft ohne Hilfskräfte bei Einhaltung einer achtstündigen täglichen Arbeitszeit bewältigt werden kann.“
  * § 31 Abs 2 Satz 2: „Die Lieferfristen sind so zu bemessen, daß Aufträge ohne Nachtarbeit, das heißt ohne Arbeit in der Zeit zwischen zwanzig Uhr und sechs Uhr, und ohne Sonn- und Feiertagsarbeit ausgeführt werden können.“
  * § 31 Abs 2 Satz 3: „Ist eine Heimarbeiterin für mehrere Auftraggeber tätig, so darf die gesamte Arbeitsmenge das angeführte Ausmaß nicht überschreiten.“
  * § 31 Abs 2 Satz 4: „Die Heimarbeiterin hat, falls sie für mehrere Auftraggeber tätig ist, dies jedem ihrer Auftraggeber mitzuteilen.“
  * § 31 Abs 2 Satz 5: „Auf Antrag des Auftraggebers, der Mittelsperson oder der Heimarbeiterin hat das Arbeitsinspektorat darüber zu entscheiden, welche Arbeitsmenge ausgegeben werden darf.“
  * § 31 Abs 2 Satz 6: „(BGBl. Nr. 342/1978, Art. I Z 16)“
  * § 31 Abs 3: „Die §§ 10 und 12 gelten sinngemäß mit der Maßgabe, daß der Ausschluß von der Ausgabe von Heimarbeit einer Kündigung oder Entlassung gleichzuhalten ist.“
  * § 31 Abs 4 Satz 1: „Über den Abs. 3 hinaus dürfen Heimarbeiterinnen während der Schwangerschaft und bis zum Ablauf von vier Monaten nach der Entbindung mit Ausnahme jener Zeiträume, während deren die Ausgabe von Heimarbeit auf Grund der Beschäftigungsverbote nach diesem Bundesgesetz untersagt ist, bei der Ausgabe von Heimarbeit im Vergleich zu den anderen Heimarbeiterinnen des gleichen Auftraggebers nicht benachteiligt werden.“
  * § 31 Abs 4 Satz 2: „§ 10 Abs. 7 ist sinngemäß anzuwenden.“
  * § 31 Abs 5 Satz 1: „Heimarbeiterinnen, die entgegen Abs. 4 bei der Ausgabe von Heimarbeit benachteiligt worden sind, können auf Leistung des dadurch entgangenen Entgelts klagen.“
  * § 31 Abs 5 Satz 2: „Der Berechnung des entgangenen Entgelts ist das Entgelt zugrunde zu legen, das die Heimarbeiterin in den letzten dreizehn Wochen vor Eintritt der Benachteiligung erzielt hat oder das ihr bei Bestehen eines Heimarbeitsgesamtvertrages oder eines Heimarbeitstarifes gebührt hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `Justiz` `MuttSchG §27` und `§31`, `MSchG 1979 §24`, `§25`, `§27`, `§31` (je
0 Treffer).

## Befunde

* **Im Haushalt nur drei Gründe (`mschg_haushalt_kuendigung`):** Wirtschaftliche Verhältnisse, Wegfall des
  Beschäftigungsgrundes oder Einverständnis in der Tagsatzung nach Belehrung; ohne einen davon ist eine Kündigung mit
  Zustimmung nicht zu haben.
* **Heimarbeit zählt zusammen (`mschg_heimarbeit_menge`):** Die acht Stunden gelten für alle Auftraggeber zusammen.

## Annahmen

* Die Arbeitsmenge wird als die Minuten gerechnet, die eine vollwertige Arbeitskraft ohne Hilfskräfte dafür braucht.
* „Nachtarbeit“ ist die Zeit von 20 bis 6 Uhr, in vollen Stunden von 0 bis 23.

## Nicht modelliert

* Ob eine Dienstnehmerin unter das Hausgehilfen- und Hausangestelltengesetz fällt (Eingabe).
* Verfahren vor dem Arbeitsinspektorat (§ 31 Abs 2 Satz 5) und die Klage nach Abs 5.
* Welcher der beiden Maßstäbe des § 31 Abs 5 Satz 2 bei Gesamtvertrag oder Tarif vorgeht: Der Text sagt „oder“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 bis 31 MSchG 1979 | `mschg_haushalt_kuendigung`, `mschg_heimarbeit_menge`

set_option autoImplicit false

/-! @nicht-modelliert 10008464/p31/abs2/satz5: Entscheidung des Arbeitsinspektorats auf Antrag (Verfahren).
    @nicht-modelliert 10008464/p31/abs2/satz6: Fundstellenangabe ohne Inhalt. -/

namespace AustrianLawLean.MSchG.HaushaltHeimarbeit24

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.MSchG.Mutterschutz

/-! ## Privater Haushalt (§§ 24, 25, 27) -/

/-- § 24: Gelten die Abschnitte 2 bis 7 mit den Abweichungen der §§ 25 und 27? Nur unter allen drei Voraussetzungen;
    fehlt eine, sagt § 24 nichts (die Dienstnehmerin fällt dann unter die allgemeinen oder andere Regeln).
    @key 10008464/p24/t1 -/
def haushaltsregeln (hghag privaterHaushalt inHausgemeinschaft : Wertung) : Wertung :=
  Wertung.und (Wertung.und hghag privaterHaushalt) inHausgemeinschaft

/-- Die Vorschriften, zu denen § 25 etwas sagt. -/
inductive Vorschrift25 where
  /-- §§ 7 und 16. -/
  | p7 | p16
  /-- §§ 15 bis 15d, 15m und 15q (Karenz). -/
  | karenz
  deriving DecidableEq, Repr

/-- § 25 für eine Dienstnehmerin nach § 24: §§ 7 und 16 gelten nicht; die Karenzvorschriften nur, wenn die
    Hausgemeinschaft für die Dauer der Karenz aufgelöst wird.
    @key 10008464/p25/t1/satz1, 10008464/p25/t1/satz2 -/
def anwendbar25 (v : Vorschrift25) (hausgemeinschaftAufgeloest : Bool) : Bool :=
  match v with
  | .p7 | .p16 => false
  | .karenz => hausgemeinschaftAufgeloest

/-- § 27 Satz 1: Gründe, aus denen das Gericht der Kündigung zustimmt: (1) Änderung der wirtschaftlichen
    Verhältnisse, sodass keine Arbeitskraft beschäftigt werden kann, (2) Wegfall des maßgebenden Grundes, (3)
    Einverständnis in der Tagsatzung nach Rechtsbelehrung.
    @key 10008464/p27/t1/satz1 -/
def zustimmungsgrund27 (kannNichtBeschaeftigen grundWeggefallen einverstandenNachBelehrung : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder kannNichtBeschaeftigen grundWeggefallen) einverstandenNachBelehrung

/-- § 27: Folge einer Kündigung im Haushalt. Eine Zustimmung ohne Grund nach § 27 gibt es nicht zu erteilen; ohne
    wirksame Zustimmung ist die Kündigung rechtsunwirksam (Satz 2), außer bei Unkenntnis (§ 10 Abs 2).
    @key 10008464/p27/t1/satz2 -/
def kuendigungHaushalt (lage : Lage) (kenntnis nachgemeldet grund zustimmungErteilt : Bool) : Kuendigung :=
  kuendigung lage kenntnis nachgemeldet (grund && zustimmungErteilt)

theorem mschg_haushalt_kuendigung :
    zustimmungsgrund27 .nein .nein .nein = .nein ∧ zustimmungsgrund27 .ja .nein .nein = .ja ∧
    zustimmungsgrund27 .nein .ja .nein = .ja ∧ zustimmungsgrund27 .nein .nein .ja = .ja ∧
    zustimmungsgrund27 .nein .offen .nein = .offen ∧
    kuendigungHaushalt .schwanger true false false true = .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger false false false false = .wirksamOhneKenntnis ∧
    kuendigungHaushalt .schwanger true false true false = .rechtsunwirksam ∧
    kuendigungHaushalt .schwanger true false true true = .wirksamMitGerichtszustimmung ∧
    haushaltsregeln .ja .ja .ja = .ja ∧ haushaltsregeln .ja .ja .nein = .nein ∧
    haushaltsregeln .ja .nein .ja = .nein ∧ haushaltsregeln .nein .ja .ja = .nein ∧
    haushaltsregeln .offen .ja .ja = .offen ∧
    anwendbar25 .p7 true = false ∧ anwendbar25 .p16 true = false ∧ anwendbar25 .karenz true = true ∧
    anwendbar25 .karenz false = false := by decide

/-! ## Heimarbeit (§ 31) -/

/-- § 31 Abs 1: Auf die Beschäftigung mit Heimarbeit sind die Abschnitte 2 bis 7 mit den Abweichungen der Abs 2 und 3
    anzuwenden: Die §§ 6 bis 8 werden zur Mengen- und Lieferfristregel (Abs 2), Kündigung und Entlassung umfassen den
    Ausschluss von der Ausgabe (Abs 3). Hier die Gleichstellung.
    @key 10008464/p31/abs1, 10008464/p31/abs3 -/
def kuendigungHeimarbeit (lage : Lage) (kenntnis nachgemeldet ausschlussMitZustimmung : Bool) : Kuendigung :=
  kuendigung lage kenntnis nachgemeldet ausschlussMitZustimmung

/-- § 31 Abs 2 Satz 1 und 3: Darf diese Menge ausgegeben werden? `mengen` sind die Arbeitsminuten je Tag aus den
    Aufträgen aller Auftraggeber; höchstens acht Stunden.
    @key 10008464/p31/abs2/satz1, 10008464/p31/abs2/satz3 -/
def mengeZulaessig (mengen : List Nat) : Bool := decide (mengen.foldl (· + ·) 0 ≤ 480)

/-- § 31 Abs 2 Satz 2: Kann der Auftrag in den Stunden `arbeitsstunden` (Beginnstunde 0 bis 23) ausgeführt werden,
    ohne Nachtarbeit (20 bis 6 Uhr) und ohne Sonn- und Feiertagsarbeit?
    @key 10008464/p31/abs2/satz2 -/
def lieferfristZulaessig (arbeitsstunden : List Nat) (sonnOderFeiertagNoetig : Bool) : Bool :=
  !sonnOderFeiertagNoetig && arbeitsstunden.all (fun h => decide (6 ≤ h) && decide (h < 20))

/-- § 31 Abs 2 Satz 4: Wer für mehrere Auftraggeber tätig ist, muss es jedem mitteilen. `none`: höchstens ein
    Auftraggeber.
    @key 10008464/p31/abs2/satz4 -/
def mitteilungErfuellt (auftraggeber mitgeteiltAn : Nat) : Option Bool :=
  if auftraggeber ≤ 1 then none else some (decide (auftraggeber ≤ mitgeteiltAn))

theorem mschg_heimarbeit_menge :
    mengeZulaessig [480] = true ∧ mengeZulaessig [481] = false ∧ mengeZulaessig [240, 240] = true ∧
    mengeZulaessig [300, 181] = false ∧
    lieferfristZulaessig [6, 19] false = true ∧ lieferfristZulaessig [20] false = false ∧
    lieferfristZulaessig [5] false = false ∧ lieferfristZulaessig [10] true = false ∧
    mitteilungErfuellt 2 2 = some true ∧ mitteilungErfuellt 2 1 = some false ∧ mitteilungErfuellt 1 0 = none ∧
    kuendigungHeimarbeit .schwanger true false false = .rechtsunwirksam ∧
    kuendigungHeimarbeit .schwanger false false false = .wirksamOhneKenntnis ∧
    kuendigungHeimarbeit .schwanger true false true = .wirksamMitGerichtszustimmung := by decide

/-- Zeiten, in denen das Benachteiligungsverbot gilt. -/
inductive Benachteiligung where
  | verboten
  /-- Außerhalb von Schwangerschaft und vier Monaten nach der Entbindung, oder während eines Beschäftigungsverbots. -/
  | nichtNachAbs4
  deriving DecidableEq, Repr

/-- § 31 Abs 4 Satz 1: Gegenüber den anderen Heimarbeiterinnen desselben Auftraggebers darf sie in der Schwangerschaft
    und bis vier Monate nach der Entbindung bei der Ausgabe nicht benachteiligt werden, außer während der
    Ausgabeverbote. `monateSeitEntbindung`: abgelaufene Monatsfristen.
    @key 10008464/p31/abs4/satz1 -/
def benachteiligungsverbot (lage : Lage) (ausgabeverbot : Bool) : Benachteiligung :=
  if ausgabeverbot then .nichtNachAbs4
  else match lage with
    | .schwanger => .verboten
    | .nachEntbindung m => if m < 4 then .verboten else .nichtNachAbs4
    | _ => .nichtNachAbs4

/-- § 31 Abs 4 Satz 2: § 10 Abs 7 (einvernehmliche Auflösung) gilt sinngemäß.
    @key 10008464/p31/abs4/satz2 -/
def einvernehmlichHeimarbeit (schriftlich minderjaehrig bescheinigung : Bool) : Option Bool :=
  Aufloesung.einvernehmlich schriftlich minderjaehrig bescheinigung

/-- § 31 Abs 5 Satz 2: Welche Beträge als Berechnungsgrundlage in Betracht kommen: der Verdienst der letzten 13 Wochen
    oder, bei Gesamtvertrag oder Tarif, das danach Gebührende. Der Text ordnet keinen Vorrang an.
    @key 10008464/p31/abs5/satz2 -/
def berechnungsgrundlagen (letzte13Wochen : Nat) (nachVertragOderTarif : Option Nat) : List Nat :=
  match nachVertragOderTarif with
  | none => [letzte13Wochen]
  | some t => [letzte13Wochen, t]

/-- § 31 Abs 5 Satz 1: Klage auf das entgangene Entgelt nur bei Benachteiligung entgegen Abs 4.
    @key 10008464/p31/abs5/satz1 -/
def klageMoeglich (lage : Lage) (ausgabeverbot benachteiligt : Bool) : Bool :=
  benachteiligt && (benachteiligungsverbot lage ausgabeverbot == .verboten)

theorem mschg_heimarbeit_benachteiligung :
    benachteiligungsverbot .schwanger false = .verboten ∧
    benachteiligungsverbot .schwanger true = .nichtNachAbs4 ∧
    benachteiligungsverbot (.nachEntbindung 3) false = .verboten ∧
    benachteiligungsverbot (.nachEntbindung 4) false = .nichtNachAbs4 ∧
    benachteiligungsverbot .sonst false = .nichtNachAbs4 ∧
    klageMoeglich .schwanger false true = true ∧ klageMoeglich .schwanger false false = false ∧
    klageMoeglich .sonst false true = false ∧
    einvernehmlichHeimarbeit true true false = some false ∧ einvernehmlichHeimarbeit true false false = none ∧
    berechnungsgrundlagen 500 none = [500] ∧ berechnungsgrundlagen 500 (some 600) = [500, 600] := by decide

end AustrianLawLean.MSchG.HaushaltHeimarbeit24
