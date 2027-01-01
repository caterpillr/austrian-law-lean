import AustrianLawLean.ASchG.ArbeitsstoffeErsetzen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitsstoffe (§§ 223 bis 231 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 223 (`NOR40232842`), § 224 (`NOR40232843`), § 225 (`NOR40232844`), § 226 (`NOR40232845`), § 227 (`NOR40232846`), § 228 (`NOR40232847`), § 229 (`NOR40232848`), § 230 (`NOR40232849`), § 231 (`NOR40232850`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Was Gefahrenklassen bedeuten, folgt der CLP-Verordnung (§ 223 Abs 2); die Einstufung selbst ist Eingabe.

Zitate:
* **§ 225 Abs 6 Satz 1:** „Die erstmalige Verwendung biologischer Arbeitsstoffe der Risikogruppe 2, 3 oder 4 ist der Land- und Forstwirtschaftsinspektion mindestens 30 Tage vor dem Beginn der Arbeiten schriftlich zu melden.“
* **§ 230 Abs 1:** „Stehen krebserzeugende (Gefahrenklasse 3.5 – Keimzellmutagenität), fortpflanzungsgefährdende (Gefahrenklasse 3.7 – Reproduktionstoxizität) oder biologische Arbeitsstoffe der Risikogruppe 3 oder 4 in Verwendung, …“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

* **Art:** Redaktionsfehler. **Wortlaut:** § 230 Abs 1: „krebserzeugende (Gefahrenklasse 3.5 – Keimzellmutagenität)“; § 47 Abs 1 ASchG: „krebserzeugende (Gefahrenklasse 3.6 – Karzinogenität), erbgutverändernde (Gefahrenklasse 3.5 – Keimzellmutagenität)“. Vermutlich sind die Worte dazwischen ausgefallen; schon das Bundesgesetzblatt (BGBl. I Nr. 78/2021) hat die Lücke (`site/fehler/lag-230-abs-1-erbgutveraendernde.md`). **Modell:** krebserzeugend ja, erbgutverändernd offen.

## Vergleich mit anderen Gesetzen

§§ 224, 225 und 230 bauen wie §§ 41, 42 und 47 ASchG; `ASchG.ArbeitsstoffeErsetzen` rechnet Kauf, Ermittlung, Ersatz, Meldefrist und Untersagung. § 225 Abs 5 und 6 entsprechen § 42 Abs 5 und 6 ASchG; ob eine Verwendung ohne Absicht zu melden ist, sagt das Gesetz nicht ausdrücklich (im ASchG-Modul aus der Verordnung), hier ebenso offen. **Abweichend:** § 230 Abs 1 LAG nennt erbgutverändernde Stoffe nicht, § 47 Abs 1 ASchG schon.

## Nicht modelliert

* `@nicht-modelliert 20011524/p223/abs1: Begriff Arbeitsstoff und Verwenden`
* `@nicht-modelliert 20011524/p223/abs2/satz2: Verweis auf die Kriterien der CLP-Verordnung`
* `@nicht-modelliert 20011524/p223/abs3-7: Begriffsbestimmungen der Gefahrenklassen und Risikogruppen, Einstufung ist Eingabe`
* `@nicht-modelliert 20011524/p224/abs1: Vergewisserungspflicht`
* `@nicht-modelliert 20011524/p224/abs2: Ermittlungspflicht`
* `@nicht-modelliert 20011524/p224/abs3/satz1: Einleitung`
* `@nicht-modelliert 20011524/p225/abs4: Entscheidung der Behörde im Zweifelsfall`
* `@nicht-modelliert 20011524/p225/abs7/satz1: Begründungspflicht auf Verlangen`
* `@nicht-modelliert 20011524/p226/abs2: Rangordnung der Maßnahmen ohne rechenbare Bedingung`
* `@nicht-modelliert 20011524/p226/abs3-4: Maßnahmen bei erwartbarer Überschreitung und biologischen Stoffen, Pflichten`
* `@nicht-modelliert 20011524/p227/abs1: Verpackung`
* `@nicht-modelliert 20011524/p227/abs3-4: Lagerung, Zutrittsverbot und Kennzeichnung`
* `@nicht-modelliert 20011524/p228/abs1-2: Begriffe MAK und TRK`
* `@nicht-modelliert 20011524/p228/abs3/satz2: Anstrebungspflicht`
* `@nicht-modelliert 20011524/p228/abs5-7: Maßnahmen bei Überschreitung und für Stoffe ohne Grenzwert`
* `@nicht-modelliert 20011524/p229/abs2-8: Messung brand- und explosionsgefährlicher Stoffe, Verfahren und Wiederholung „angemessen“`
* `@nicht-modelliert 20011524/p230/abs2-4: Inhalt, Aufbewahrung und Übermittlung des Verzeichnisses, 40 Jahre beim Unfallversicherungsträger`
* `@nicht-modelliert 20011524/p231: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 223 bis 231 LAG (Arbeitsstoffe: Gefährlichkeit, Ersatz, Meldung, Grenzwerte, Verzeichnis) | `lag_verzeichnis_erbgut`, `lag_meldung_dreissig_tage`

namespace AustrianLawLean.LAG.Arbeitsstoffe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.ASchG.ArbeitsstoffeErsetzen (Stoffart Annahme Anlass Meldung)
open AustrianLawLean.ASchG.Arbeitsstoffe (Risikogruppe)

/-- § 223 Abs 2 und 8: Ist der Arbeitsstoff gefährlich? Explosions-, brand- oder gesundheitsgefährlich, biologisch (außer Risikogruppe 1 ohne erkennbares Risiko), Gas unter Druck oder metallkorrosiv.
    @key 20011524/p223/abs2/satz1
    @key 20011524/p223/abs8/satz1
    @key 20011524/p223/abs8/z1
    @key 20011524/p223/abs8/z2 -/
def gefaehrlich (explosivBrandOderGesundheit druckgasOderMetallkorrosiv : Bool) (biologisch : Option Risikogruppe) (keinErkennbaresRisiko : Bool) : Bool :=
  explosivBrandOderGesundheit || druckgasOderMetallkorrosiv ||
  (match biologisch with
    | some g => !(g == .eins && keinErkennbaresRisiko)
    | none => false)

/-- § 224 Abs 3: Annahme beim Erwerb (Aufbau wie § 41 Abs 4 ASchG).
    @key 20011524/p224/abs3/z1
    @key 20011524/p224/abs3/z2 -/
def annahmeBeimKauf (gekennzeichnet weissAnderes : Bool) : Annahme := ASchG.ArbeitsstoffeErsetzen.annahmeBeimKauf gekennzeichnet weissAnderes

/-- § 224 Abs 4: Muss die Einwirkung neu ermittelt werden (Aufbau wie § 41 Abs 5 und 6 ASchG)?
    @key 20011524/p224/abs4/satz1
    @key 20011524/p224/abs4/satz2
    @key 20011524/p224/abs5 -/
def neuErmitteln (gesundheitsgefaehrdendOderBiologisch : Bool) (a : Anlass) : Bool := ASchG.ArbeitsstoffeErsetzen.neuErmitteln gesundheitsgefaehrdendOderBiologisch a

-- Gleichwertiger Mutant: vertauschte Argumente von `Wertung.und` (symmetrisch).
/-- § 225 Abs 1 bis 3: Ist die Verwendung verboten, weil es ein gleichwertiges Ergebnis mit weniger Gefahr gibt? Bei krebserzeugenden, erbgutverändernden, fortpflanzungsgefährdenden Stoffen und biologischen der Gruppen 2 bis 4 immer; sonst nur bei vertretbarem Aufwand. Verdachtsstoffe (Gefahrenklasse 3.6 Kategorie 2) nennt das LAG nicht ausdrücklich; nur übereinstimmende Lesarten entscheiden.
    @key 20011524/p225/abs1/satz1
    @key 20011524/p225/abs1/z1
    @key 20011524/p225/abs1/z2
    @key 20011524/p225/abs2
    @key 20011524/p225/abs3 -/
def verboten (s : Stoffart) (gleichwertigerErsatz aufwandVertretbar : Wertung) : Wertung :=
  match s with
  | .krebsverdacht => if Wertung.und gleichwertigerErsatz aufwandVertretbar = gleichwertigerErsatz then gleichwertigerErsatz else .offen
  | _ => ASchG.ArbeitsstoffeErsetzen.verbotenWegenErsatz s gleichwertigerErsatz aufwandVertretbar

/-- § 225 Abs 5 und 6: Welche Meldung an die Land- und Forstwirtschaftsinspektion ist vor der Verwendung nötig? Biologische Stoffe der Gruppen 2 bis 4: beim ersten Mal 30 Tage vorher, wenn die Verwendung beabsichtigt ist; kommt der Stoff bei der Arbeit nur vor (etwa Keime im Stall), offen, wie im ASchG. Später nur nach wesentlicher Änderung (offen). Krebserzeugende, erbgutverändernde, fortpflanzungsgefährdende: vor dem Beginn. Andere gefährliche Stoffe: Eine Verordnung kann die Meldung verlangen (§ 231 Abs 2), offen.
    @key 20011524/p225/abs5
    @key 20011524/p225/abs6/satz1 -/
def meldung (s : Stoffart) (beabsichtigt erstmals : Bool) : Meldung :=
  match s with
  | .krebsverdacht | .andererGefaehrlicher => .offen
  | .biologisch g => if g == .eins then .keine else if erstmals && beabsichtigt then .dreissigTageVorher else .offen
  | _ => if erstmals then .vorBeginn else .offen

/-- § 225 Abs 6 Satz 1: Letzter Tag der Meldung biologischer Stoffe, wenn die Arbeit an diesem Tag beginnt (30 Tage vorher, wie § 42 Abs 6 ASchG). Wochenende: nicht geregelt, früher melden.
    @key 20011524/p225/abs6/satz1 -/
def meldenBis (beginn : Datum) : Datum := ASchG.ArbeitsstoffeErsetzen.meldenBis beginn

/-- § 225 Abs 6 Satz 2 und 3: Nach 30 Tagen darf die Zulässigkeit angenommen werden, solange nichts anderes bekannt ist.
    @key 20011524/p225/abs6/satz2
    @key 20011524/p225/abs6/satz3 -/
def alsZulaessigAnnehmen (gemeldet heute : Datum) (weissAnderes : Bool) : Bool := ASchG.ArbeitsstoffeErsetzen.alsZulaessigAnnehmen gemeldet heute weissAnderes

/-- § 225 Abs 7 Satz 2: Muss die Behörde die Beschäftigung untersagen? Wenn die verlangte Begründung fehlt und die Inspektion den Antrag stellt.
    @key 20011524/p225/abs7/satz2 -/
def untersagen (s : Stoffart) (verlangt begruendet antrag : Bool) : Bool := ASchG.ArbeitsstoffeErsetzen.untersagen s verlangt begruendet antrag

/-- § 226 Abs 1: Geschlossenes System? Für die strengen Stoffe, wenn es nach Art der Arbeit und Stand der Technik möglich ist; sonst sagt Abs 1 nichts.
    @key 20011524/p226/abs1 -/
def geschlossenesSystemNoetig (s : Stoffart) (moeglich : Wertung) : Wertung :=
  if ASchG.ArbeitsstoffeErsetzen.streng s then .oder moeglich .offen else .offen

/-- § 227 Abs 5 mit Abs 2: Ist die Kennzeichnung für die Verwendung eines gefährlichen Stoffs in Ordnung? Andere Verbote, etwa § 225, bleiben. Gekennzeichnet; ohne Kennzeichnung nur, wenn Art oder Vorgang ihr entgegenstehen und anders ausreichend informiert und unterwiesen wird.
    @key 20011524/p227/abs2/satz1
    @key 20011524/p227/abs2/satz2
    @key 20011524/p227/abs5 -/
def verwendungTrotzKennzeichnung (gekennzeichnet kennzeichnungEntgegenstehend andereUnterweisung : Bool) : Bool :=
  gekennzeichnet || (kennzeichnungEntgegenstehend && andereUnterweisung)

/-- § 228 Abs 3 Satz 1: Ist der MAK-Wert eingehalten (Werte in derselben Einheit)?
    @key 20011524/p228/abs3/satz1 -/
def makEingehalten (gemessen grenzwert : Nat) : Bool := gemessen ≤ grenzwert

/-- § 228 Abs 4: Genügt ein Wert unter dem TRK-Wert? Er muss stets möglichst weit unterschritten werden: ab dem Wert nein, darunter offen.
    @key 20011524/p228/abs4 -/
def trkGenuegt (gemessen grenzwert : Nat) : Wertung := if grenzwert ≤ gemessen then .nein else .offen

/-- § 229 Abs 1: Sind wiederkehrende Messungen nötig? Bei Verwendung eines Stoffs mit Grenzwert oder wenn sein Auftreten nicht sicher auszuschließen ist.
    @key 20011524/p229/abs1 -/
def messungNoetig (verwendet auftretenSicherAusgeschlossen : Bool) : Wertung :=
  if verwendet || !auftretenSicherAusgeschlossen then .ja else .offen

/-- § 230 Abs 1: Muss ein Verzeichnis der Ausgesetzten geführt werden? Krebserzeugende und fortpflanzungsgefährdende Stoffe und biologische der Gruppen 3 und 4 ja. Erbgutverändernde nennt der Satz nur in einer Klammer, die zu „krebserzeugend“ steht (siehe Spannungen): offen. Sonst offen (§ 231 Abs 2).
    @key 20011524/p230/abs1 -/
def verzeichnisNoetig : Stoffart → Wertung
  | .krebserzeugend | .fortpflanzungsgefaehrdend => .ja
  | .biologisch g => if g == .drei || g == .vier then .ja else .offen
  | .erbgutveraendernd | .krebsverdacht | .andererGefaehrlicher => .offen

/-! ## Sätze -/

/-- Befund (§ 230 Abs 1): Beim Verzeichnis fehlt „erbgutverändernd“ im Wortlaut; § 47 Abs 1 ASchG nennt es. -/
theorem lag_verzeichnis_erbgut :
    verzeichnisNoetig .erbgutveraendernd = .offen ∧ verzeichnisNoetig .krebserzeugend = .ja ∧
    verzeichnisNoetig .fortpflanzungsgefaehrdend = .ja ∧ verzeichnisNoetig (.biologisch .drei) = .ja ∧
    verzeichnisNoetig (.biologisch .vier) = .ja ∧ verzeichnisNoetig (.biologisch .zwei) = .offen ∧
    verzeichnisNoetig .andererGefaehrlicher = .offen := by decide

/-- Befund: Gefährlich ist jeder biologische Stoff außer Gruppe 1 ohne erkennbares Risiko. -/
theorem lag_gefaehrlich :
    gefaehrlich false false (some .eins) true = false ∧ gefaehrlich false false (some .eins) false = true ∧
    gefaehrlich false false (some .zwei) true = true ∧ gefaehrlich false true none false = true ∧
    gefaehrlich true false none false = true ∧ gefaehrlich false false none false = false := by decide

/-- Befund (§ 225 Abs 5, 6): Erstmals verwendete biologische Stoffe 30 Tage vorher; 30 Tage nach dem 1. März ist der 30. Jänner. -/
theorem lag_meldung_dreissig_tage :
    meldung (.biologisch .zwei) true true = .dreissigTageVorher ∧ meldung (.biologisch .zwei) true false = .offen ∧
    meldung (.biologisch .zwei) false true = .offen ∧
    meldung (.biologisch .eins) true true = .keine ∧ meldung .erbgutveraendernd true true = .vorBeginn ∧
    meldung .erbgutveraendernd true false = .offen ∧ meldung .andererGefaehrlicher true true = .offen ∧ meldung .krebsverdacht true true = .offen ∧
    meldenBis ⟨2027, 3, 1⟩ = ⟨2027, 1, 30⟩ ∧ alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 3, 1⟩ false = true ∧
    alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 2, 28⟩ false = false ∧ alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 3, 1⟩ true = false := by decide +kernel

/-- Befund: Ersatz, geschlossenes System, Kennzeichnung, Grenzwerte, Messungen. -/
theorem lag_arbeitsstoffe_beispiele :
    verboten .erbgutveraendernd .ja .nein = .ja ∧ verboten .andererGefaehrlicher .ja .nein = .nein ∧
    verboten .krebsverdacht .ja .nein = .offen ∧ verboten .krebsverdacht .ja .ja = .ja ∧ verboten .krebsverdacht .nein .ja = .nein ∧
    geschlossenesSystemNoetig .krebserzeugend .ja = .ja ∧ geschlossenesSystemNoetig .krebserzeugend .nein = .offen ∧
    geschlossenesSystemNoetig .andererGefaehrlicher .ja = .offen ∧
    verwendungTrotzKennzeichnung true false false = true ∧ verwendungTrotzKennzeichnung false true true = true ∧
    verwendungTrotzKennzeichnung false true false = false ∧ verwendungTrotzKennzeichnung false false true = false ∧
    makEingehalten 50 50 = true ∧ makEingehalten 51 50 = false ∧ trkGenuegt 50 50 = .nein ∧ trkGenuegt 49 50 = .offen ∧
    messungNoetig true true = .ja ∧ messungNoetig false false = .ja ∧ messungNoetig false true = .offen ∧
    annahmeBeimKauf true false = .etikettStimmt ∧ annahmeBeimKauf false false = .keineKennzeichnungspflicht ∧
    neuErmitteln false .beschwerden = false ∧ neuErmitteln true .beschwerden = true ∧
    untersagen .krebserzeugend true false true = true ∧ untersagen .krebserzeugend true true true = false := by decide

end AustrianLawLean.LAG.Arbeitsstoffe
