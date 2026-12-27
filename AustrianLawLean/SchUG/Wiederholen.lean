import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Zeugnisse

/-!
# Überspringen und freiwillig wiederholen (§§ 26, 26a, 27 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 26 (`NOR40212063`), § 26a (`NOR40212064`), § 27 (`NOR40245004`).

Das Wiederholen nach einem nicht geschafften Jahr (§ 27 Abs 1 und 3) rechnet `SchUG.Aufsteigen`.

* **Überspringen:** je einmal in der Volksschule, bis zur 8. Schulstufe und danach. Die Grundschule muss mindestens drei Jahre dauern.
* **An den Nahtstellen:** Nach der dritten Klasse Volksschule oder nach der siebenten Schulstufe ist mit ausgezeichnetem Erfolg der direkte Wechsel in die nächste Schulart möglich.
* **Freiwillig wiederholen:** nur einmal in der ganzen Schulzeit, mit Bewilligung der Klassenkonferenz. In der semestrierten Oberstufe geht es öfter.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 26: beim VwGH je ein Treffer, sonst keiner. § 26a: keiner. § 27: beim VwGH 5 und 3, beim BVwG 14, beim VfGH keiner.

* **VwGH 82/10/0126, 25. 10. 1982** (`ECLI:AT:VWGH:1982:1982100126.X02`): Freiwillig wiederholen kann nur, wer »in der zu wiederholenden Schulstufe dem Unterricht zu folgen vermag«.
* **VwGH 96/10/0108, 27. 10. 1997** (`ECLI:AT:VWGH:1997:1996100108.X02`): § 27 Abs 2 erlaubt »nur zur Wiederholung einer Schulstufe der besuchten, nicht aber einer anderen Schulart«. Für den Wechsel gilt § 29.
* **BVwG L523 2277967-1, 10. 10. 2023** (`ECLI:AT:BVWG:2023:L523.2277967.1.00`): Für eine Privatschule mit eigenem Statut gilt § 27 Abs 2 nicht. Dort entscheidet das Statut.

## Zweifel

* **Aufnahme widerrufen (§ 26 Abs 4):** Fällt der 31. Dezember auf ein Wochenende, ist offen, ob der nächste Werktag noch zählt.
* **Überspringen über eine Grenze (§ 26 Abs 3):** Zu welchem der drei Abschnitte ein Sprung zählt, richtet das Modell nach der übersprungenen Stufe.

## Nicht modelliert

* @nicht-modelliert 10009600/p26/abs1/satz3: Einstufungsprüfung und Untersuchung im Zweifel.
* @nicht-modelliert 10009600/p26/abs3/satz1: Welche Konferenz entscheidet.
* @nicht-modelliert 10009600/p26a/abs1/s1: Einstufungsprüfung und Untersuchung im Zweifel.
* @nicht-modelliert 10009600/p26a/abs2/s1: Einstufungsprüfung und Untersuchung im Zweifel.
* @nicht-modelliert 10009600/p26a/abs3: Bekanntgabe der Entscheidung.
* @nicht-modelliert 10009600/p27/abs1: Wiederholen, wer nicht aufsteigen darf; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p27/abs2/satz4: Der Schüler darf trotz Bewilligung aufsteigen; er war schon vorher dazu berechtigt.
* @nicht-modelliert 10009600/p27/abs2/satz5: Zeugnis über die wiederholte Stufe.
* @nicht-modelliert 10009600/p27/abs2/satz6: Für das Aufsteigen zählt das günstigere Zeugnis. Das ändert nichts, weil der Schüler schon berechtigt war.
* @nicht-modelliert 10009600/p27/abs2/satz7: Der Lernbegleiter in der Klassenkonferenz.
* @nicht-modelliert 10009600/p27/abs2/satz8: Antrag durch den Lernbegleiter.
* @nicht-modelliert 10009600/p27/abs3: Kein Wiederholen über die Höchstdauer hinaus; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p27/abs4: Befreiung von Fächern, die schon Gegenstand einer Vorprüfung waren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 26, 26a, 27 SchUG: Überspringen, früherer Wechsel in die nächste Schulart, freiwilliges Wiederholen | `ueberspringen_einmal_je_abschnitt`, `nahtstelle_mit_auszeichnung`, `freiwillig_wiederholen_einmal`

namespace AustrianLawLean.SchUG.Wiederholen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende
open AustrianLawLean.SchUG.Zeugnisse (Fachnote ausgezeichnet zeugnis)

/-! ### Überspringen (§ 26) -/

/-- § 26 Abs 3 Satz 2: In jedem dieser Abschnitte darf man einmal überspringen. -/
inductive Abschnitt where
  | grundschule
  | bisZurAchten
  | nachDerAchten
  deriving DecidableEq, Repr

/-- Der Abschnitt, zu dem die übersprungene Schulstufe gehört. -/
def abschnitt (uebersprungeneStufe : Nat) : Abschnitt :=
  if uebersprungeneStufe ≤ 4 then .grundschule else if uebersprungeneStufe ≤ 8 then .bisZurAchten else .nachDerAchten

/-- Ein Antrag, eine Schulstufe zu überspringen. -/
structure Sprung where
  uebersprungeneStufe : Nat
  /-- Der Schüler ist außergewöhnlich begabt und reif genug für die übernächste Stufe. -/
  reif : Wertung
  ueberforderungZuBefuerchten : Wertung
  /-- Welche Stufen der Schüler schon übersprungen hat. -/
  schonUebersprungen : List Nat
  /-- So viele Jahre dauert die Grundschule mit dem Sprung insgesamt. -/
  grundschuljahre : Nat
  /-- In allen Fächern mit Leistungsniveaus: höheres Niveau, und Erfolg ist dort zu erwarten. Ohne solche Fächer `ja`. -/
  hoeheresNiveauZuErwarten : Wertung
  deriving DecidableEq, Repr

/-- § 26 Abs 1 bis 3: Ist der Schüler in die übernächste Stufe aufzunehmen?
    * @key 10009600/p26/abs1/satz1
    * @key 10009600/p26/abs1/satz2
    * @key 10009600/p26/abs1/satz4
    * @key 10009600/p26/abs2
    * @key 10009600/p26/abs3/satz2 -/
def Sprung.erlaubt (s : Sprung) : Wertung :=
  let a := abschnitt s.uebersprungeneStufe
  let frei := !(s.schonUebersprungen.map abschnitt).contains a && (decide (a ≠ .grundschule) || decide (3 ≤ s.grundschuljahre))
  und (ofBool frei) (und s.reif (und (nicht s.ueberforderungZuBefuerchten) s.hoeheresNiveauZuErwarten))

/-- § 26 Abs 4: Darf der Schulleiter die Aufnahme widerrufen und den Schüler in die nächste Stufe geben? Nur mit Zustimmung des Schülers und bis Ende des Kalenderjahres.
    * @key 10009600/p26/abs4/satz1
    * @key 10009600/p26/abs4/satz2 -/
def widerrufMoeglich (voraussetzungenFehlen : Wertung) (zustimmung : Bool) (aufnahme widerruf : Datum) : Wertung :=
  und (und voraussetzungenFehlen (ofBool zustimmung))
    ((Rueckwaertsfrist.mitOderOhneVerlaengerung (Datum.toTag ⟨aufnahme.jahr, 12, 31⟩)).rechtzeitig widerruf.toTag)

/-! ### Früher in die nächste Schulart (§ 26a) -/

/-- Welcher frühere Wechsel beantragt ist. -/
inductive Nahtstelle where
  /-- Abs 1: in eine höhere Stufe, als es dem Alter entspricht. `inOesterreich`: Der Schüler war unmittelbar davor in Österreich in der Schule. -/
  | hoehereStufeAlsAlter (inOesterreich : Bool)
  /-- Abs 2: ohne die letzte Stufe der bisherigen Schule. `abgeschlossen`: die letzte abgeschlossene Schulstufe. -/
  | ohneLetzteStufe (abgeschlossen : Nat)
  deriving DecidableEq, Repr

/-- § 26a Abs 1 und 2: Ist der frühere Wechsel möglich? Der Schüler braucht ein Zeugnis mit ausgezeichnetem Erfolg. Die Klassenkonferenz muss erwarten, dass er mithält, und eine Überforderung darf nicht zu befürchten sein. Ohne Schulbesuch in Österreich entfällt im Fall des Abs 1 das Zeugnis.
    * @key 10009600/p26a/abs1/satz1
    * @key 10009600/p26a/abs1/z1
    * @key 10009600/p26a/abs1/z2
    * @key 10009600/p26a/abs1/z3
    * @key 10009600/p26a/abs2/satz1
    * @key 10009600/p26a/abs2/z1
    * @key 10009600/p26a/abs2/z2
    * @key 10009600/p26a/abs2/z3 -/
def frueherWechsel (n : Nahtstelle) (z : List Fachnote) (genuegtDenAnforderungen ueberforderungZuBefuerchten : Wertung) : Wertung :=
  let zeugnisReicht := match n with
    | .hoehereStufeAlsAlter inOesterreich => !inOesterreich || ausgezeichnet true z
    | .ohneLetzteStufe abgeschlossen => (abgeschlossen == 3 || abgeschlossen == 7) && ausgezeichnet true z
  und (ofBool zeugnisReicht) (und genuegtDenAnforderungen (nicht ueberforderungZuBefuerchten))

/-! ### Freiwillig wiederholen (§ 27 Abs 2 und 2a) -/

/-- Ein Antrag auf freiwillige Wiederholung. -/
structure Freiwillig where
  berechtigtAufzusteigen : Bool
  /-- Ab der 10. Schulstufe an einer Schule mit semestrierter Oberstufe (Abs 2a). -/
  semestrierteOberstufe : Bool
  /-- Der Schüler soll einen Leistungsrückstand aufholen. -/
  rueckstandAufholen : Wertung
  /-- Der Rückstand kommt aus der Entwicklung, dem Umfeld oder der Gesundheit. -/
  grundAnerkannt : Wertung
  einordnungZuErwarten : Wertung
  /-- Der Schüler kann dem Unterricht der Stufe folgen, die er wiederholen will (VwGH 82/10/0126). -/
  kannUnterrichtFolgen : Wertung
  /-- Letzte Stufe einer Schulart, ausgenommen die 4. Klasse Volksschule und die letzte Stufe einer Sonderschule. -/
  letzteStufe : Bool
  schonFreiwilligWiederholt : Bool
  /-- § 27 Abs 3: Die Höchstdauer wäre überschritten, oder der Schulbesuch endet nach § 33 Abs 2 lit f (`Schuldauer.endetNachErsterStufe`, mit der Ausnahme des § 82a). -/
  nachAbs3Ausgeschlossen : Bool
  deriving DecidableEq, Repr

/-- § 27 Abs 2 und 2a: Muss die Klassenkonferenz die freiwillige Wiederholung bewilligen? Der Verwaltungsgerichtshof verlangt zusätzlich, dass der Schüler dem Unterricht folgen kann.
    * @key 10009600/p27/abs2/satz1
    * @key 10009600/p27/abs2/satz2
    * @key 10009600/p27/abs2/satz3
    * @key 10009600/p27/abs2a/satz1
    * @key 10009600/p27/abs2a/z1
    * @key 10009600/p27/abs2a/z2
    * @key 10009600/p27/abs2a/z3 -/
def Freiwillig.bewilligen (f : Freiwillig) : Wertung :=
  let grenzen := f.berechtigtAufzusteigen && !f.nachAbs3Ausgeschlossen &&
    (f.semestrierteOberstufe || (!f.letzteStufe && !f.schonFreiwilligWiederholt))
  und (ofBool grenzen) (und f.rueckstandAufholen (und (if f.semestrierteOberstufe then .ja else f.grundAnerkannt) (und f.einordnungZuErwarten f.kannUnterrichtFolgen)))

/-! ### Sätze -/

/-- Beispiel: ein begabtes Kind will die zweite Klasse Volksschule überspringen, die Volksschule dauert dann drei Jahre. -/
def beispielSprung : Sprung := ⟨2, .ja, .nein, [], 3, .ja⟩

/-- **Überspringen:** einmal in der Volksschule, einmal bis zur 8. Schulstufe, einmal danach. Mit weniger als drei Jahren Volksschule geht es nicht. -/
theorem ueberspringen_einmal_je_abschnitt :
    beispielSprung.erlaubt = .ja ∧ ({ beispielSprung with grundschuljahre := 2 }).erlaubt = .nein ∧
    ({ beispielSprung with schonUebersprungen := [4] }).erlaubt = .nein ∧ ({ beispielSprung with schonUebersprungen := [5] }).erlaubt = .ja ∧
    ({ beispielSprung with uebersprungeneStufe := 6, schonUebersprungen := [2], grundschuljahre := 0 }).erlaubt = .ja ∧
    ({ beispielSprung with uebersprungeneStufe := 5, schonUebersprungen := [8] }).erlaubt = .nein ∧
    ({ beispielSprung with uebersprungeneStufe := 10, schonUebersprungen := [2, 8] }).erlaubt = .ja ∧
    ({ beispielSprung with uebersprungeneStufe := 10, schonUebersprungen := [9] }).erlaubt = .nein ∧
    ({ beispielSprung with reif := .nein }).erlaubt = .nein ∧ ({ beispielSprung with ueberforderungZuBefuerchten := .ja }).erlaubt = .nein ∧
    ({ beispielSprung with hoeheresNiveauZuErwarten := .nein }).erlaubt = .nein ∧ ({ beispielSprung with reif := .offen }).erlaubt = .offen := by decide

/-- **Klappt es nicht,** kann das Kind bis 31. Dezember in die nächste Stufe zurück. Im Jahr 2028 fällt der Tag auf einen Sonntag; der Dienstag danach, 2. Jänner 2029, ist offen. -/
theorem widerruf_bis_jahresende :
    widerrufMoeglich .ja true ⟨2027, 9, 6⟩ ⟨2027, 12, 31⟩ = .ja ∧ widerrufMoeglich .ja true ⟨2027, 9, 6⟩ ⟨2028, 1, 3⟩ = .nein ∧
    widerrufMoeglich .ja false ⟨2027, 9, 6⟩ ⟨2027, 12, 1⟩ = .nein ∧ widerrufMoeglich .nein true ⟨2027, 9, 6⟩ ⟨2027, 12, 1⟩ = .nein ∧
    widerrufMoeglich .ja true ⟨2028, 9, 4⟩ ⟨2029, 1, 2⟩ = .offen ∧ widerrufMoeglich .ja true ⟨2028, 9, 4⟩ ⟨2029, 1, 3⟩ = .nein := by decide +kernel

/-- **Nahtstellen:** Nach der dritten Klasse Volksschule mit ausgezeichnetem Erfolg ist der Wechsel ins Gymnasium möglich, nach der zweiten nicht. Ohne ausgezeichneten Erfolg geht es nicht. -/
theorem nahtstelle_mit_auszeichnung :
    frueherWechsel (.ohneLetzteStufe 3) (zeugnis 6 4 0) .ja .nein = .ja ∧ frueherWechsel (.ohneLetzteStufe 3) (zeugnis 4 6 0) .ja .nein = .nein ∧
    frueherWechsel (.ohneLetzteStufe 2) (zeugnis 6 4 0) .ja .nein = .nein ∧ frueherWechsel (.ohneLetzteStufe 7) (zeugnis 6 4 0) .ja .nein = .ja ∧
    frueherWechsel (.ohneLetzteStufe 8) (zeugnis 6 4 0) .ja .nein = .nein ∧ frueherWechsel (.ohneLetzteStufe 4) (zeugnis 6 4 0) .ja .nein = .nein ∧
    frueherWechsel (.ohneLetzteStufe 3) (zeugnis 6 4 0) .nein .nein = .nein ∧ frueherWechsel (.ohneLetzteStufe 3) (zeugnis 6 4 0) .ja .ja = .nein ∧
    frueherWechsel (.hoehereStufeAlsAlter true) (zeugnis 4 6 0) .ja .nein = .nein ∧ frueherWechsel (.hoehereStufeAlsAlter true) (zeugnis 6 4 0) .ja .nein = .ja ∧
    frueherWechsel (.hoehereStufeAlsAlter false) [] .ja .nein = .ja := by decide

/-- Beispiel: Der Schüler darf aufsteigen, war länger krank und will das Jahr deshalb wiederholen. -/
def beispielFreiwillig : Freiwillig := ⟨true, false, .ja, .ja, .ja, .ja, false, false, false⟩

/-- **Freiwillig wiederholen:** einmal in der ganzen Schulzeit und nicht in der letzten Klasse einer Schulart. In der semestrierten Oberstufe gilt beides nicht, und der Grund für den Rückstand ist egal. -/
theorem freiwillig_wiederholen_einmal :
    beispielFreiwillig.bewilligen = .ja ∧ ({ beispielFreiwillig with schonFreiwilligWiederholt := true }).bewilligen = .nein ∧
    ({ beispielFreiwillig with letzteStufe := true }).bewilligen = .nein ∧ ({ beispielFreiwillig with grundAnerkannt := .nein }).bewilligen = .nein ∧
    ({ beispielFreiwillig with rueckstandAufholen := .nein }).bewilligen = .nein ∧ ({ beispielFreiwillig with einordnungZuErwarten := .nein }).bewilligen = .nein ∧
    ({ beispielFreiwillig with kannUnterrichtFolgen := .nein }).bewilligen = .nein ∧ ({ beispielFreiwillig with kannUnterrichtFolgen := .offen }).bewilligen = .offen ∧
    ({ beispielFreiwillig with nachAbs3Ausgeschlossen := true }).bewilligen = .nein ∧ ({ beispielFreiwillig with berechtigtAufzusteigen := false }).bewilligen = .nein ∧
    ({ beispielFreiwillig with semestrierteOberstufe := true, schonFreiwilligWiederholt := true, letzteStufe := true, grundAnerkannt := .nein }).bewilligen = .ja ∧
    ({ beispielFreiwillig with semestrierteOberstufe := true, nachAbs3Ausgeschlossen := true }).bewilligen = .nein := by decide

end AustrianLawLean.SchUG.Wiederholen
