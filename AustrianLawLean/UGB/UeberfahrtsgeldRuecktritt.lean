import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Beförderung von Reisenden, Überfahrtsgeld und Rücktritt (§§ 664 bis 670, § 671 Abs 1 Satz 1, §§ 676 bis 678 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 664 (`NOR12022201`), § 665 (`NOR12022202`), § 666 (`NOR12022203`), § 667 (`NOR12022204`), § 668 (`NOR12022205`), § 669 (`NOR12022206`), § 670 (`NOR12022207`), § 671 (`NOR12022208`), § 676 (`NOR12022213`), § 677 (`NOR12022214`), § 678 (`NOR12022215`).

Fünftes Buch ‚Seehandel‘, Fünfter Abschnitt ‚Frachtgeschäft zur Beförderung von Reisenden‘. Die genannten Bestimmungen stehen laut RIS seit 1. 3. 1939 in Kraft; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. § 675 fehlt im geltenden Text, ebenso die §§ 679 bis 699. **Geltung:** formell geltendes Recht ohne praktischen Anwendungsfall (Paket 10; RIS-Anmerkung zu § 662: keine österreichischen Häfen).

**Vorrang des Unionsrechts.** Für heutige Seereisen gehen, soweit sie gelten, die Verordnung (EG) Nr. 392/2009 (Haftung für Reisende und Gepäck auf See, mit dem Athener Übereinkommen) und die Verordnung (EU) Nr. 1177/2010 (Fahrgastrechte bei Reisen auf See und Binnengewässern) vor. Verordnung 392/2009 gilt nach Art. 2 für jede internationale Beförderung und für die Seebeförderung innerhalb eines Mitgliedstaats auf Schiffen der Klassen A und B, wenn das Schiff die Flagge eines Mitgliedstaats führt oder dort registriert ist, der Beförderungsvertrag dort geschlossen wurde oder Abgangs- oder Bestimmungsort dort liegt (ab spätestens 31. 12. 2012). Verordnung 1177/2010 gilt ab 18. 12. 2012 nach Art. 2 vor allem für Fahrgäste mit Einschiffungshafen in der Union, mit Ausnahmen (u. a. Schiffe bis zwölf Fahrgäste). Das Modell rechnet nur den UGB-Text und prüft diese Verordnungen nicht.

Modelliert ist eine Entscheidung: Wie viel Überfahrtsgeld zahlt der Reisende (volles, halbes, anteiliges, keines) nach Ereignis und Zeitpunkt, wer nach § 669 zurücktreten darf und dass der im Vertrag genannte Reisende sein Recht nicht abtreten kann.

Zitate:
* **§ 664 UGB:**
  * § 664: „Ist der Reisende in dem Überfahrtsvertrage genannt, so ist er nicht befugt, das Recht auf die Überfahrt an einen anderen abzutreten.“
* **§ 665 UGB:**
  * § 665: „Der Reisende ist verpflichtet, alle die Schiffsordnung betreffenden Anweisungen des Schiffers zu befolgen.“
* **§ 666 UGB:**
  * § 666: „Der Reisende, der sich vor oder nach dem Antritte der Reise nicht rechtzeitig an Bord begibt, hat das volle Überfahrtsgeld zu bezahlen, wenn der Schiffer die Reise antritt oder fortsetzt, ohne auf ihn zu warten.“
* **§ 667 UGB:**
  * § 667 Abs 1: „Wenn der Reisende vor dem Antritte der Reise den Rücktritt von dem Überfahrtsvertrag erklärt oder stirbt oder durch Krankheit oder einen anderen in seiner Person sich ereignenden Zufall zurückzubleiben genötigt wird, so ist nur die Hälfte des Überfahrtsgeldes zu zahlen.“
  * § 667 Abs 2: „Wenn nach dem Antritt der Reise der Rücktritt erklärt wird oder einer der erwähnten Zufälle sich ereignet, so ist das volle Überfahrtsgeld zu zahlen.“
* **§ 668 UGB:**
  * § 668: „Der Überfahrtsvertrag tritt außer Kraft, wenn durch einen Zufall das Schiff verlorengeht (§ 628, Abs. 1 Nr. 1).“
* **§ 669 UGB:**
  * § 669 Abs 1: „Der Reisende ist befugt, von dem Vertrage zurückzutreten, wenn ein Krieg ausbricht, infolgedessen das Schiff nicht mehr als frei betrachtet werden kann und der Gefahr der Aufbringung ausgesetzt wäre, oder wenn die Reise durch eine das Schiff betreffende Verfügung von hoher Hand aufgehalten wird.“
  * § 669 Abs 2: „Das Recht des Rücktritts steht auch dem Verfrachter zu, wenn er in einem der vorstehenden Fälle die Reise aufgibt oder wenn das Schiff hauptsächlich zur Beförderung von Gütern bestimmt ist und die Unternehmung unterbleiben muß, weil die Güter ohne sein Verschulden nicht befördert werden können.“
* **§ 670 UGB:**
  * § 670 Abs 1: „In allen Fällen, in denen nach den §§ 668, 669 der Überfahrtsvertrag aufgelöst wird, ist kein Teil zur Entschädigung des anderen verpflichtet.“
  * § 670 Abs 2: „Ist jedoch die Auflösung erst nach dem Antritte der Reise erfolgt, so hat der Reisende das Überfahrtsgeld nach dem Verhältnisse der zurückgelegten zur ganzen Reise zu zahlen.“
  * § 670 Abs 3: „Bei der Berechnung des zu zahlenden Betrags ist die Vorschrift des § 631 maßgebend.“
* **§ 671 UGB:**
  * § 671 Abs 1 Satz 1: „Muß das Schiff während der Reise ausgebessert werden, so hat der Reisende, auch wenn er die Ausbesserung nicht abwartet, das volle Überfahrtsgeld zu zahlen.“
  * § 671 Abs 1 Satz 2: „Wartet er die Ausbesserung ab, so hat ihm der Verfrachter bis zum Wiederantritte der Reise ohne besondere Vergütung Wohnung zu gewähren, auch die nach dem Überfahrtsvertrag in Ansehung der Beköstigung ihm obliegenden Pflichten weiter zu erfüllen.“
  * § 671 Abs 2: „Erbietet sich jedoch der Verfrachter, den Reisenden mit einer anderen gleich guten Schiffsgelegenheit ohne Beeinträchtigung der übrigen vertragsmäßigen Rechte des Reisenden nach dem Bestimmungshafen zu befördern und weigert sich der Reisende, von dem Anerbieten Gebrauch zu machen, so hat er auf Gewährung von Wohnung und Kost bis zum Wiederantritte der Reise nicht weiter Anspruch.“
* **§ 676 UGB:**
  * § 676: „Wird ein Schiff zur Beförderung von Reisenden einem Dritten verfrachtet, sei es im ganzen oder zu einem Teile oder dergestalt, daß eine bestimmte Zahl von Reisenden befördert werden soll, so gelten für das Rechtsverhältnis zwischen dem Verfrachter und dem Dritten die Vorschriften des vierten Abschnitts, soweit die Natur der Sache ihre Anwendung zuläßt.“
* **§ 677 UGB:**
  * § 677: „Wenn in den folgenden Abschnitten dieses Buches die Fracht erwähnt wird, so sind darunter, sofern nicht das Gegenteil bestimmt ist, auch die Überfahrtsgelder zu verstehen.“
* **§ 678 UGB:**
  * § 678: „Die auf das Auswanderungswesen sich beziehenden Landesgesetze werden, auch soweit sie privatrechtliche Vorschriften enthalten, durch die Vorschriften dieses Abschnitts nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: je Paragraph ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze, bis 100 Treffer) für §§ 664 bis 670, 671, 676 bis 678 (Treffer nur unter ‚HGB §664‘, einer; sonst 0). Daneben die Wörter Haverei, Konnossement, Überfahrt, Überfahrtsgeld, Schiffsreise, Kreuzfahrt und Verfrachter in Rechtssätzen und Entscheidungstexten (Justiz und VwGH). Der VfGH wurde nicht abgefragt. 

* § 664 (Anknüpfung Personenbeförderung zur See), OGH **RS0111821** (`ECLI:AT:OGH0002:1999:RS0111821`, 6Ob295/98w; 1999-03-25): »Die sogenannte Vercharterung einer Segelyacht zu Vergnügungsreisen auf dem Meer ist dann Personenbeförderung zur See und keine Vermietung der Yacht, wenn der Bootseigentümer selbst (hier mit seiner Mannschaft) die Navigation als Kapitän übernimmt.« Einordnung: Abgrenzung zur Miete, keine Aussage zu den Regeln des Überfahrtsgeldes; das Modell rechnet sie nicht. Im Volltext der Entscheidung kommen die §§ 666 bis 670 nicht vor.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* Wer wegen Krankheit nicht rechtzeitig an Bord geht, fällt dem Wortlaut nach unter § 666 (volles Überfahrtsgeld) und unter § 667 Abs 1 (Hälfte). Das Modell nimmt § 667 Abs 1 als die besondere Regel (Krankheit oder ein Zufall in der Person vor dem Antritt); eine andere Lesart gäbe das volle Überfahrtsgeld.
* § 670 Abs 1 schließt Entschädigungen aus, Abs 2 gibt bei Auflösung ‚erst nach dem Antritte der Reise‘ einen Anteil. Dass vor dem Antritt nichts zu zahlen ist, folgt aus dem ‚jedoch‘ des Abs 2; so liest es das Modell.
* Der Anteil richtet sich nach § 631 (nicht allein nach der Entfernung, ohne Formel); das Modell nimmt ihn als Eingabe.
* Bei § 669 ist der Rücktritt des Reisenden im Modell an die Voraussetzungen des Abs 1 gebunden; steht fest, dass sie fehlen, gilt der gewöhnliche Rücktritt nach § 667.

## Befunde

* Der Rücktritt vor dem Antritt kostet die Hälfte, ist er nach § 669 gerechtfertigt, nichts (`ruecktritt_vor_und_nach`).

## Nicht modelliert

* @nicht-modelliert p665/t1: Verhaltenspflicht (Anweisungen zur Schiffsordnung befolgen) ohne Rechtsfolge im Paragraphen.
* @nicht-modelliert p676/t1: Verweis auf den Vierten Abschnitt, ‚soweit die Natur der Sache ihre Anwendung zuläßt‘; welche Vorschriften das sind, ist eine Auslegungsfrage ohne Tatbestand im Text.
* @nicht-modelliert p678/t1: Vorbehalt für Landesgesetze zum Auswanderungswesen, ohne eigene Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 664 bis 670, 671, 677 UGB (Seehandel: Überfahrtsgeld nach Ereignis und Zeitpunkt, Rücktritt, Abtretung) | `entgelt_666_667_gdw`, `ruecktritt_vor_und_nach`, `ruecktritt_669_gdw`, `betrag_anteil`

namespace AustrianLawLean.UGB.UeberfahrtsgeldRuecktritt

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 664: Abtretung -/

/-- § 664: Ist der Reisende im Überfahrtsvertrag genannt, ist er nicht befugt, das Recht auf die Überfahrt abzutreten; sonst sagt der Text nichts.

@key p664/t1 -/
def abtretungsbefugnis (imVertragGenannt : Wertung) : Wertung :=
  match imVertragGenannt with
  | .ja => .nein
  | _ => .offen

/-- **Befund (§ 664):** Die Befugnis fehlt genau bei Nennung; nie `ja`. -/
theorem abtretung_664_gdw (w : Wertung) :
    (abtretungsbefugnis w = .nein ↔ w = .ja) ∧ abtretungsbefugnis w ≠ .ja := by
  cases w <;> decide

/-! ## § 669: Wer darf zurücktreten? -/

/-- Der Zurücktretende. -/
inductive Teil669 where
  /-- Der Reisende. -/
  | reisende
  /-- Der Verfrachter. -/
  | verfrachter
  deriving DecidableEq, Repr

/-- Die Umstände des § 669. Alle Felder sind Pflichtangaben. -/
structure Lage669 where
  /-- Ein Krieg bricht aus. -/
  krieg : Wertung
  /-- Infolgedessen ist das Schiff nicht mehr frei und der Gefahr der Aufbringung ausgesetzt. -/
  schiffUnfreiUndGefaehrdet : Wertung
  /-- Die Reise wird durch eine das Schiff betreffende Verfügung von hoher Hand aufgehalten. -/
  hoheHand : Wertung
  /-- Der Verfrachter gibt die Reise auf. -/
  verfrachterGibtAuf : Wertung
  /-- Das Schiff ist hauptsächlich zur Beförderung von Gütern bestimmt. -/
  hauptsaechlichGueter : Wertung
  /-- Die Unternehmung muss unterbleiben, weil die Güter ohne sein Verschulden nicht befördert werden können. -/
  gueterOhneVerschuldenNichtBefoerderbar : Wertung
  deriving DecidableEq, Repr

/-- Die beiden Fälle des Abs 1: Krieg mit Unfreiheit und Gefährdung des Schiffs, oder Aufhalten durch hohe Hand. -/
def fall669 (l : Lage669) : Wertung :=
  Wertung.oder (Wertung.und l.krieg l.schiffUnfreiUndGefaehrdet) l.hoheHand

/-- § 669: Das Rücktrittsrecht des Reisenden (Abs 1) und des Verfrachters (Abs 2: wenn er in einem der Fälle des Abs 1 die Reise aufgibt, oder wenn das Güterschiff die Güter ohne sein Verschulden nicht befördern kann). Ob ein anderer Grund ein Recht gibt, sagt § 669 nicht.

@key p669/abs1
@key p669/abs2 -/
def ruecktrittsrecht669 (t : Teil669) (l : Lage669) : Wertung :=
  match t with
  | .reisende => match fall669 l with | .ja => .ja | _ => .offen
  | .verfrachter =>
    match Wertung.oder (Wertung.und (fall669 l) l.verfrachterGibtAuf)
      (Wertung.und l.hauptsaechlichGueter l.gueterOhneVerschuldenNichtBefoerderbar) with
    | .ja => .ja
    | _ => .offen

/-- Lage ohne jeden Umstand. -/
def beispielRuhig : Lage669 := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 669):** Der Reisende darf genau bei Krieg mit unfreiem, gefährdetem Schiff oder bei hoher Hand zurücktreten; der Krieg allein genügt nicht. -/
theorem ruecktritt_669_gdw (k s h : Wertung) :
    ruecktrittsrecht669 .reisende { beispielRuhig with krieg := k, schiffUnfreiUndGefaehrdet := s, hoheHand := h } = .ja ↔
      (k = .ja ∧ s = .ja) ∨ h = .ja := by
  cases k <;> cases s <;> cases h <;> decide

/-- **Befund (§ 669 Abs 2):** Der Verfrachter braucht im Kriegs- oder Verfügungsfall die Aufgabe der Reise, oder das Güterschiff, dessen Güter ohne sein Verschulden nicht befördert werden können. -/
theorem ruecktritt_669_verfrachter :
    ruecktrittsrecht669 .verfrachter { beispielRuhig with hoheHand := .ja } = .offen ∧
      ruecktrittsrecht669 .verfrachter { beispielRuhig with hoheHand := .ja, verfrachterGibtAuf := .ja } = .ja ∧
      ruecktrittsrecht669 .verfrachter { beispielRuhig with verfrachterGibtAuf := .ja } = .offen ∧
      ruecktrittsrecht669 .verfrachter { beispielRuhig with hauptsaechlichGueter := .ja, gueterOhneVerschuldenNichtBefoerderbar := .ja } = .ja ∧
      ruecktrittsrecht669 .verfrachter { beispielRuhig with gueterOhneVerschuldenNichtBefoerderbar := .ja } = .offen := by decide

/-! ## §§ 666 bis 671: Überfahrtsgeld -/

/-- Antritt der Reise. -/
inductive Zeitpunkt where
  /-- Vor dem Antritt. -/
  | vorAntritt
  /-- Nach dem Antritt. -/
  | nachAntritt
  deriving DecidableEq, Repr

/-- Was passiert. -/
inductive Ereignis where
  /-- Der Reisende geht nicht rechtzeitig an Bord (§ 666); der Schiffer tritt die Reise an oder setzt sie fort, ohne zu warten. -/
  | nichtRechtzeitigAnBord (ohneZuWarten : Wertung)
  /-- Der Reisende erklärt den Rücktritt (§ 667); `recht669` sagt, ob ihm § 669 Abs 1 ein Recht gibt (§ 669). -/
  | ruecktritt (recht669 : Wertung)
  /-- Tod des Reisenden. -/
  | tod
  /-- Krankheit oder ein anderer Zufall in seiner Person nötigt ihn zurückzubleiben. -/
  | krankheitOderZufall
  /-- Das Schiff geht durch Zufall verloren (§ 668). -/
  | schiffsverlust
  /-- Der Verfrachter tritt nach § 669 Abs 2 zurück. -/
  | verfrachterTrittZurueck (recht : Wertung)
  /-- Das Schiff muss während der Reise ausgebessert werden (§ 671 Abs 1). -/
  | ausbesserung
  deriving DecidableEq, Repr

/-- Die Höhe des zu zahlenden Überfahrtsgeldes. -/
inductive Geld where
  /-- Das volle Überfahrtsgeld. -/
  | voll
  /-- Die Hälfte. -/
  | halb
  /-- Nach dem Verhältnis der zurückgelegten zur ganzen Reise (§§ 670 Abs 2, 631). -/
  | anteilig
  /-- Nichts. -/
  | keines
  /-- Der Text regelt den Fall nicht. -/
  | nichtGeregelt
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 670 Abs 1 und 2: Folge der Auflösung nach §§ 668, 669: vor dem Antritt nichts, danach der Anteil.

@key p670/abs1
@key p670/abs2 -/
def aufgeloest (z : Zeitpunkt) : Geld :=
  match z with
  | .vorAntritt => .keines
  | .nachAntritt => .anteilig

/-- § 667: Rücktritt, Tod, Krankheit oder Zufall in der Person: vor dem Antritt die Hälfte, danach voll. -/
def gewoehnlich (z : Zeitpunkt) : Geld :=
  match z with
  | .vorAntritt => .halb
  | .nachAntritt => .voll

/-- Die Entscheidung: Was zahlt der Reisende? Ein Rücktritt mit feststehendem Recht nach § 669 löst den Vertrag nach § 670 auf, ohne feststehendes Recht gilt § 667; ist das Recht offen, stimmen beide nie überein, das Ergebnis ist offen. Beim Nichterscheinen verlangt § 666, dass der Schiffer ohne zu warten fährt.

@key p666/t1
@key p668/t1
@key p667/abs1
@key p667/abs2
@key p671/abs1/satz1 -/
def ueberfahrtsgeld (z : Zeitpunkt) (e : Ereignis) : Geld :=
  match e with
  | .nichtRechtzeitigAnBord w => match w with | .ja => .voll | .nein => .nichtGeregelt | .offen => .offen
  | .ruecktritt r => match r with | .ja => aufgeloest z | .nein => gewoehnlich z | .offen => .offen
  | .tod => gewoehnlich z
  | .krankheitOderZufall => gewoehnlich z
  | .schiffsverlust => aufgeloest z
  | .verfrachterTrittZurueck r => match r with | .ja => aufgeloest z | .nein => .nichtGeregelt | .offen => .offen
  | .ausbesserung => match z with | .nachAntritt => .voll | .vorAntritt => .nichtGeregelt

/-- **Befund (§§ 666, 667):** Wer nicht rechtzeitig kommt, zahlt voll, wenn ohne Warten gefahren wird; Tod und Krankheit kosten vor dem Antritt die Hälfte, danach voll. -/
theorem entgelt_666_667_gdw (z : Zeitpunkt) :
    ueberfahrtsgeld z (.nichtRechtzeitigAnBord .ja) = .voll ∧ ueberfahrtsgeld z (.nichtRechtzeitigAnBord .nein) = .nichtGeregelt ∧
      ueberfahrtsgeld .vorAntritt .tod = .halb ∧ ueberfahrtsgeld .nachAntritt .tod = .voll ∧
      ueberfahrtsgeld .vorAntritt .krankheitOderZufall = .halb ∧ ueberfahrtsgeld .nachAntritt .krankheitOderZufall = .voll := by
  cases z <;> decide

/-- **Befund (§§ 667, 669, 670):** Der Rücktritt ohne Recht kostet vor dem Antritt die Hälfte und danach voll; mit Recht nach § 669 nichts und danach den Anteil. -/
theorem ruecktritt_vor_und_nach :
    ueberfahrtsgeld .vorAntritt (.ruecktritt .nein) = .halb ∧ ueberfahrtsgeld .nachAntritt (.ruecktritt .nein) = .voll ∧
      ueberfahrtsgeld .vorAntritt (.ruecktritt .ja) = .keines ∧ ueberfahrtsgeld .nachAntritt (.ruecktritt .ja) = .anteilig ∧
      ueberfahrtsgeld .vorAntritt (.ruecktritt .offen) = .offen := by decide

/-- **Befund (§§ 668, 669 Abs 2, 670):** Schiffsverlust und berechtigter Rücktritt des Verfrachters wirken gleich; ein unberechtigter Rücktritt ist nicht geregelt. -/
theorem aufloesung_668_670 (z : Zeitpunkt) :
    ueberfahrtsgeld z .schiffsverlust = ueberfahrtsgeld z (.verfrachterTrittZurueck .ja) ∧
      ueberfahrtsgeld z (.verfrachterTrittZurueck .nein) = .nichtGeregelt ∧
      ueberfahrtsgeld .vorAntritt .schiffsverlust = .keines ∧ ueberfahrtsgeld .nachAntritt .schiffsverlust = .anteilig := by
  cases z <;> decide

/-- **Befund (§ 671 Abs 1 Satz 1):** Nach dem Antritt kostet die Ausbesserung das volle Geld; vor dem Antritt sagt der Text nichts. -/
theorem ausbesserung_671 :
    ueberfahrtsgeld .nachAntritt .ausbesserung = .voll ∧ ueberfahrtsgeld .vorAntritt .ausbesserung = .nichtGeregelt := by decide

/-! ## Betrag -/

/-- § 667, § 670: Der zu zahlende Betrag in Cent als Spanne (abgerundet, aufgerundet). Der Anteil (Zähler, Nenner) ist eine Eingabe nach § 631; er muss höchstens eins sein.

@key p670/abs3 -/
def betragCent (ueberfahrtsgeldCent : Nat) (g : Geld) (anteil : Option (Nat × Nat)) : Option (Nat × Nat) :=
  match g with
  | .voll => some (ueberfahrtsgeldCent, ueberfahrtsgeldCent)
  | .halb => some (ueberfahrtsgeldCent / 2, (ueberfahrtsgeldCent + 1) / 2)
  | .keines => some (0, 0)
  | .anteilig =>
    match anteil with
    | some (z, n) =>
      if 0 < n ∧ z ≤ n then some (ueberfahrtsgeldCent * z / n, (ueberfahrtsgeldCent * z + n - 1) / n) else none
    | none => none
  | .nichtGeregelt | .offen => none

/-- **Befund (§ 670 Abs 2 und 3):** Der Anteil kostet nie mehr als das volle Überfahrtsgeld. -/
theorem betrag_anteil (p z n u o : Nat) (h : betragCent p .anteilig (some (z, n)) = some (u, o)) : u ≤ p ∧ o ≤ p := by
  unfold betragCent at h
  simp only at h
  split at h
  · rename_i hb
    injection h with h
    injection h with h1 h2
    subst h1; subst h2
    have hz : p * z ≤ p * n := Nat.mul_le_mul_left p hb.2
    constructor
    · calc p * z / n ≤ p * n / n := Nat.div_le_div_right hz
        _ = p := Nat.mul_div_cancel _ hb.1
    · have : p * z + n - 1 < (p + 1) * n := by
        rw [Nat.add_mul]; omega
      have := Nat.div_lt_iff_lt_mul hb.1 |>.mpr this
      omega
  · exact absurd h (by simp)

/-- Beispiele: halbes Geld bei ungeradem Betrag, Anteil zwei Drittel, Anteil über eins oder ohne Anteil: keine Zahl. -/
theorem betrag_667_beispiele :
    betragCent 10001 .halb none = some (5000, 5001) ∧ betragCent 10000 .anteilig (some (2, 3)) = some (6666, 6667) ∧
      betragCent 10000 .anteilig (some (4, 3)) = none ∧ betragCent 10000 .anteilig none = none ∧
      betragCent 10000 .voll none = some (10000, 10000) ∧ betragCent 10000 .keines none = some (0, 0) := by decide

/-- Die Hälfte eines geraden Betrags ist ohne Rundung eindeutig. -/
theorem halb_gerade : betragCent 10000 .halb none = some (5000, 5000) := by decide

/-! ## § 677 -/

/-- § 677: Zählen die Überfahrtsgelder, wo die folgenden Abschnitte die Fracht erwähnen? Ja, außer das Gegenteil ist bestimmt.

@key p677/t1 -/
def ueberfahrtsgeldZaehltAlsFracht (inFolgendenAbschnittenErwaehnt gegenteilBestimmt : Wertung) : Wertung :=
  Wertung.und inFolgendenAbschnittenErwaehnt (Wertung.nicht gegenteilBestimmt)

/-- **Befund (§ 677):** In den folgenden Abschnitten zählt das Überfahrtsgeld als Fracht, außer das Gegenteil ist bestimmt. -/
theorem fracht_677_beispiele :
    ueberfahrtsgeldZaehltAlsFracht .ja .nein = .ja ∧ ueberfahrtsgeldZaehltAlsFracht .ja .ja = .nein ∧
      ueberfahrtsgeldZaehltAlsFracht .ja .offen = .offen := by decide

end AustrianLawLean.UGB.UeberfahrtsgeldRuecktritt
