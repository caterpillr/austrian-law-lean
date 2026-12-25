import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Verpachtung (§§ 32 bis 36, 40, 47, 52, 56, 58)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 25. Dezember 2026. Burgenländisches Jagdgesetz 2017, StF LGBl. Nr. 24/2017,
Gesetzesnummer 20001124. Dokumentnummern: § 12 (`LBG40018900`), § 32 (`LBG40026682`, seit 4. 7. 2024), § 33 (`LBG40018921`),
§ 34 (`LBG40018922`), § 35 (`LBG40018923`), § 36 (`LBG40024527`, seit 2. 3. 2022), § 40 (`LBG40018928`), § 47 (`LBG40018935`),
§ 52 (`LBG40018940`), § 56 (`LBG40018944`), § 58 (`LBG40018946`), § 170 (`LBG40026698`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 32 Abs 1 (Auszug):** „Der Jagdausschuss hat in der laufenden Jagdperiode einen Beschluss mit Zustimmung von mindestens zwei Drittel
  der abgegebenen Stimmen zu fällen, in welcher Form die Verpachtung zu erfolgen hat. Kommt dieser Beschluss nicht zu Stande, ist das
  Genossenschaftsjagdgebiet zu versteigern.“
* **§ 34 Abs 1:** „Zur Pachtung sind Personen nur zuzulassen, wenn 1. ihnen die Ausstellung einer Jagdkarte nicht zu verweigern ist (§ 64),
  2. die in den vorangegangenen zehn Jagdjahren mindestens drei Jahre im Besitz einer burgenländischen Jahresjagdkarte oder im Besitz einer
  in einem anderen Bundesland, in dem zur Erlangung der ersten Jagdkarte eine Eignungsprüfung vorgesehen ist, ausgestellten Jagdkarte waren,
  3. sie das 19. Lebensjahr vollendet haben.“
* **§ 35 Abs 5:** „Auf die ersten 115 ha Jagdfläche dürfen höchsten zwei Jagdgesellschafterinnen oder Jagdgesellschafter, je weitere 115 ha
  Jagdfläche kann höchstens eine Jagdgesellschafterin oder ein Jagdgesellschafter entfallen.“
* **§ 36 Abs 2 (Auszug):** „Hiefür ist die Anwesenheit von mindestens der Hälfte der Mitglieder des Jagdausschusses und eine Mehrheit von
  zwei Dritteln der abgegebenen Stimmen erforderlich.“ […] „Der Beschluss des Jagdausschusses tritt außer Kraft und das
  Genossenschaftsjagdgebiet ist im Wege der öffentlichen Versteigerung zu verpachten, wenn die Widerspruch erhebenden Mitglieder der
  Jagdgenossenschaft über das Eigentum von mehr als der Hälfte der im Genossenschaftsjagdgebiet gelegenen Grundflächen verfügen.“
* **§ 40 Abs 2 (Auszug):** „[…] das zu erlegende Leggeld (Vadium), in der Höhe von mindestens 10% des Ausrufpreises […]“
* **§ 47 Abs 6:** „Bei einer Wertsicherung des Pachtbetrages ist die Kaution erst dann zu ergänzen, wenn sie unter 95% des Pachtbetrages
  sinkt.“
* **§ 58 Abs 3 (Auszug):** „Die Verpachtung von Teilen eines Eigenjagdgebietes ist nur unter der Voraussetzung zulässig, dass sowohl der
  verpachtete als auch der in die Verpachtung nicht einbezogene Gebietsteil mindestens 300 ha umfasst […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2017 in Kraft (§ 170 Abs 1). § 32 steht im RIS in der Fassung seit 4. Juli 2024, § 36 seit 2. März 2022;
`verpachtungsform` und `freihaendigBeschluss` geben davor `none`. Die übrigen Funktionen
beschreiben die Fassung seit 1. Mai 2017; für die Zeit davor (Bgld. Jagdgesetz 2004) sagen sie nichts.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Bgld 2017“ insgesamt 24 Treffer, keiner zu §§ 32 bis 58;
„JagdG Bgld 2017 §34“, „§35“ und „§56“: je 0 Treffer.

## Befunde

* **Wie weitere 115 ha gezählt werden, lässt der Text offen (`hoechstzahl_offen`):** Bei 200 ha sind zwei Gesellschafter sicher zulässig,
  vier sicher nicht; bei drei hängt es daran, ob eine angefangene Stufe zählt.
* **Schweigen des Jagdausschusses führt zur Versteigerung (`ohne_beschluss_versteigerung`).**
* **Kaution bei Wertsicherung (`kaution_wertsicherung`):** Zwischen 95 % und 100 % des Pachtbetrags ist nicht nachzuschießen; dass das auch nach einer Verwendung der
  Kaution gilt, ist eine Lesart.

## Nicht modelliert

* § 32 Abs 2 und § 58 Abs 2 (Dauer der Verpachtung), § 33 (Kreis der Pächter), § 34 Abs 3 und 4 (Gemeinden, Vertretung bei auswärtigem Wohnsitz), § 35 Abs 2 bis 4 und 6 bis 12 außer der Höchstzahl, § 36 Abs 1 und 3,
  § 37 bis § 39, § 41 bis § 46 (Versteigerung, Jagdverwalter).
* § 47 Abs 2 bis 4 und 7, § 48 bis § 51, § 53 bis § 55, § 57, § 58 Abs 1 und 5.
* § 58 Abs 4: Für die Verpachtung von Eigenjagden gelten §§ 33, 34, 35 und 39 Z 1 sowie § 56 Z 1 bis 3, 5, 6 und 8 sinngemäß.
* § 16 Abs 7 (Vorpachtrecht: Pachtvertrag mit Eigenjagdberechtigten) und § 43 (Genossenschaftsjagdverwalter, wenn nicht
  verpachtet ist): Ausnahmen zu `verpachtungsform`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 58 Burgenländisches Jagdgesetz 2017: Form der Verpachtung, Pächtervoraussetzungen, Höchstzahl der Jagdgesellschafter, Widerspruch, Vadium, Kaution, Teilverpachtung | `hoechstzahl_offen`, `ohne_beschluss_versteigerung`, `kaution_wertsicherung`

namespace AustrianLawLean.BgldJagdG.Pacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 32 in der geltenden Fassung: seit 4. Juli 2024. -/
def giltAb32 : Datum := ⟨2024, 7, 4⟩

/-- § 32 Abs 1: die Formen der Verpachtung. -/
inductive Form where
  | freiesUebereinkommen
  | versteigerung
  deriving DecidableEq, Repr

/-- § 32 Abs 1: Die Form folgt dem Beschluss für `vorschlag` mit `dafuer` von `abgegeben` Stimmen; ohne Zweidrittelmehrheit wird
    versteigert. `none` vor der Fassung vom 4. Juli 2024 und bei mehr Ja-Stimmen als abgegebenen (unmögliche Eingabe).
    Gilt für die Genossenschaftsjagd im Regelfall des § 32; nicht erfasst sind das Vorpachtrecht nach § 16 Abs 7 (Pachtvertrag
    mit Eigenjagdberechtigten) und der Genossenschaftsjagdverwalter bei nicht verpachteter Jagd nach § 43. -/
def verpachtungsform (am : Datum) (vorschlag : Form) (dafuer abgegeben : Nat) : Option Form :=
  if Datum.lt am giltAb32 || decide (abgegeben < dafuer) then none
  else if decide (0 < abgegeben) && decide (2 * abgegeben ≤ 3 * dafuer) then some vorschlag
  else some .versteigerung

/-- § 34 Abs 1: die Angaben über eine Einzelperson als Pächterin oder Pächter. -/
structure Person where
  /-- Z 1: Die Jagdkarte wäre ihr nach § 64 zu verweigern. -/
  karteZuVerweigern : Bool
  /-- Z 2: Jahre mit passender Jagdkarte in den vorangegangenen zehn Jagdjahren. -/
  kartenjahre : Nat
  alter : Nat
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Zulassung zur Pachtung; `ausgeschlossen`: Ausschluss durch die Bezirksverwaltungsbehörde nach Abs 2. -/
def zulassbar (p : Person) (ausgeschlossen : Bool) : Bool :=
  !p.karteZuVerweigern && decide (3 ≤ p.kartenjahre) && decide (19 ≤ p.alter) && !ausgeschlossen

/-- § 34 Abs 2: Der Ausschluss darf längstens eine Jagdperiode dauern (§ 12 Abs 1: neun Jahre, hier in Monaten). -/
def ausschlussdauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 108)

/-- § 35 Abs 5: die Höchstzahl, wenn nur volle weitere 115 ha (Quadratmeter) zählen. -/
def hoechstzahlVolle (flaeche : Nat) : Nat := 2 + (flaeche - 1150000) / 1150000

/-- § 35 Abs 5: die Höchstzahl, wenn jede angefangene weitere Stufe von 115 ha zählt. -/
def hoechstzahlAngefangen (flaeche : Nat) : Nat := 2 + (flaeche - 1150000 + 1149999) / 1150000

/-- § 35 Abs 1 und 5: Ist eine Jagdgesellschaft mit `mitglieder` Personen auf `flaeche` Quadratmetern der Zahl nach zulässig? Der Text sagt
    nicht, ob eine angefangene weitere Stufe zählt; dazwischen `offen`. -/
def gesellschaftsgroesse (flaeche mitglieder : Nat) : Wertung :=
  if mitglieder < 2 || hoechstzahlAngefangen flaeche < mitglieder then nein
  else if mitglieder ≤ hoechstzahlVolle flaeche then ja else offen

/-- § 36 Abs 2: Beschluss über Pächter und Bedingungen: mindestens die Hälfte der `mitglieder` anwesend und zwei Drittel der `abgegeben`
    Stimmen dafür. `none` vor der Fassung vom 2. März 2022. -/
def freihaendigBeschluss (am : Datum) (mitglieder anwesend dafuer abgegeben : Nat) : Option Bool :=
  if Datum.lt am ⟨2022, 3, 2⟩ then none
  else some (decide (mitglieder ≤ 2 * anwesend) && decide (anwesend ≤ mitglieder) && decide (0 < abgegeben) &&
    decide (abgegeben ≤ anwesend) && decide (dafuer ≤ abgegeben) && decide (2 * abgegeben ≤ 3 * dafuer))

/-- § 36 Abs 2: Widerspruch binnen vier Wochen ab Anschlag; die Verschiebung eines freien Endtags ist offen (§ 33 Abs 2 AVG oder Art 5
    EuFrÜb). -/
def widerspruchRechtzeitig (anschlag tag : Datum) : Wertung := rechtzeitigAvgOderArt5 (anschlag.plusTage 28) tag

/-- § 36 Abs 2: Der Beschluss fällt, wenn rechtzeitig Widersprechende mehr als die Hälfte der Grundfläche haben. `none`, wenn mehr
    Fläche widerspricht, als es gibt. -/
def beschlussFaellt (flaecheDagegen flaecheGesamt : Nat) (rechtzeitig : Wertung) : Option Wertung :=
  if decide (flaecheGesamt < flaecheDagegen) then none
  else some (und (ofBool (decide (flaecheGesamt < 2 * flaecheDagegen))) rechtzeitig)

/-- § 40 Abs 1: zwischen Kundmachung und Versteigerungstermin mindestens vier Wochen. -/
def terminZulaessig (kundmachung termin : Datum) : Bool := Datum.le (kundmachung.plusTage 28) termin

/-- § 40 Abs 2: Das Vadium muss mindestens 10 % des Ausrufpreises sein (Cent). -/
def vadiumReicht (vadium ausrufpreis : Nat) : Bool := decide (ausrufpreis ≤ 10 * vadium)

/-- § 47 Abs 5 und 6: Ist die Kaution (Cent) zu ergänzen? Ohne Wertsicherung unter dem Jahrespachtbetrag, mit Wertsicherung erst unter 95 %.
    Dass die 95-%-Grenze bei wertgesicherten Verträgen auch gilt, wenn die Kaution durch Verwendung gesunken ist, ist eine Lesart. -/
def kautionZuErgaenzen (kaution pacht : Nat) (wertsicherung : Bool) : Bool :=
  if wertsicherung then decide (100 * kaution < 95 * pacht) else decide (kaution < pacht)

/-- § 52: Die Unterverpachtung braucht die Zustimmung des Jagdausschusses und eine Klausel im bestätigten Pachtvertrag; die
    Weiterverpachtung nur die Zustimmung. -/
def ueberlassungZulaessig (unterverpachtung zustimmung klausel : Bool) : Bool := zustimmung && (!unterverpachtung || klausel)

/-- § 56: Die Auflösung nach Z 1 gibt es nur auf Antrag der Verpächterin oder des Verpächters, nach Z 2 bis 9 auch von Amts wegen.
    `ziffer` außerhalb 1 bis 9: kein Grund (`none`). -/
def vonAmtsWegen (ziffer : Nat) : Option Bool := if 1 ≤ ziffer && ziffer ≤ 9 then some (decide (2 ≤ ziffer)) else none

/-- § 58 Abs 3: Teilverpachtung einer Eigenjagd nur, wenn der verpachtete und der übrige Teil je mindestens 300 ha haben. -/
def teilverpachtungFlaechen (verpachtet rest : Nat) : Bool := decide (3000000 ≤ verpachtet) && decide (3000000 ≤ rest)

/-! ## Sätze -/

/-- § 32 Abs 1: Genau zwei Drittel tragen die gewählte Form, eine Stimme weniger führt zur Versteigerung. -/
theorem bgld_verpachtung_zweidrittel :
    verpachtungsform ⟨2030, 3, 1⟩ .freiesUebereinkommen 4 6 = some .freiesUebereinkommen ∧
    verpachtungsform ⟨2030, 3, 1⟩ .freiesUebereinkommen 3 6 = some .versteigerung ∧
    verpachtungsform ⟨2024, 7, 3⟩ .freiesUebereinkommen 6 6 = none := by decide

/-- § 32 Abs 1 Satz 3: Ohne abgegebene Stimmen wird versteigert. -/
theorem ohne_beschluss_versteigerung (am : Datum) (v : Form) (h : Datum.lt am giltAb32 = false) :
    verpachtungsform am v 0 0 = some .versteigerung := by
  simp [verpachtungsform, h]

/-- § 34 Abs 1: An den Grenzen: 19 Jahre und drei Kartenjahre; ein Verweigerungsgrund oder ein Ausschluss schließt aus. -/
theorem zulassung_grenzen :
    zulassbar ⟨false, 3, 19⟩ false = true ∧ zulassbar ⟨false, 2, 19⟩ false = false ∧ zulassbar ⟨false, 3, 18⟩ false = false ∧
    zulassbar ⟨true, 10, 50⟩ false = false ∧ zulassbar ⟨false, 10, 50⟩ true = false := by decide

example : ausschlussdauerZulaessig 108 = true ∧ ausschlussdauerZulaessig 109 = false := by decide

/-- § 35 Abs 5: 115 ha tragen sicher zwei; 200 ha sicher zwei, bei drei offen, vier sicher nicht; 230 ha sicher drei; eine Person allein
    ist keine Gesellschaft. -/
theorem hoechstzahl_offen :
    gesellschaftsgroesse 1150000 2 = ja ∧ gesellschaftsgroesse 1150000 3 = nein ∧ gesellschaftsgroesse 2000000 2 = ja ∧
    gesellschaftsgroesse 2000000 3 = offen ∧ gesellschaftsgroesse 2000000 4 = nein ∧ gesellschaftsgroesse 2300000 3 = ja ∧
    gesellschaftsgroesse 9000000 1 = nein := by decide

/-- § 36 Abs 2: Bei sieben Mitgliedern genügen vier Anwesende mit drei Ja-Stimmen; drei Anwesende nie. -/
theorem freihaendig_grenzen :
    freihaendigBeschluss ⟨2030, 3, 1⟩ 7 4 3 4 = some true ∧ freihaendigBeschluss ⟨2030, 3, 1⟩ 7 4 2 4 = some false ∧
    freihaendigBeschluss ⟨2030, 3, 1⟩ 7 3 3 3 = some false ∧ freihaendigBeschluss ⟨2022, 3, 1⟩ 7 7 7 7 = none := by decide

/-- § 36 Abs 2: Genau die Hälfte der Fläche genügt nicht, mehr als die Hälfte schon; verspäteter Widerspruch bewirkt nichts. -/
theorem widerspruch_haelfte :
    beschlussFaellt 500 1000 ja = some nein ∧ beschlussFaellt 501 1000 ja = some ja ∧
    beschlussFaellt 1000 1000 nein = some nein ∧ beschlussFaellt 1001 1000 ja = none := by decide

/-- § 36 Abs 2: Anschlag am 1. März 2030, der 29. März ist der letzte Tag, der 30. März zu spät (ein Samstag; bis dahin keine
    Verschiebung, weil der rechnerische letzte Tag ein Freitag ist). -/
theorem widerspruch_frist :
    widerspruchRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 3, 29⟩ = ja ∧ widerspruchRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 3, 30⟩ = nein := by
  decide +kernel

/-- § 40: 28 Tage genügen, 27 nicht; Vadium genau 10 % genügt. -/
theorem versteigerung_grenzen :
    terminZulaessig ⟨2030, 1, 2⟩ ⟨2030, 1, 30⟩ = true ∧ terminZulaessig ⟨2030, 1, 2⟩ ⟨2030, 1, 29⟩ = false ∧
    vadiumReicht 100000 1000000 = true ∧ vadiumReicht 99999 1000000 = false := by decide

/-- § 47 Abs 5 und 6: Bei 96 % ist nur ohne Wertsicherung zu ergänzen, unter 95 % immer. -/
theorem kaution_wertsicherung :
    kautionZuErgaenzen 96 100 true = false ∧ kautionZuErgaenzen 96 100 false = true ∧ kautionZuErgaenzen 95 100 true = false ∧
    kautionZuErgaenzen 94 100 true = true ∧ kautionZuErgaenzen 100 100 false = false := by decide

/-- § 52, § 56, § 58 Abs 3: je ein Grenzfall. -/
theorem ueberlassung_aufloesung_teilung :
    ueberlassungZulaessig true true false = false ∧ ueberlassungZulaessig false true false = true ∧
    ueberlassungZulaessig true true true = true ∧ ueberlassungZulaessig false false true = false ∧
    vonAmtsWegen 1 = some false ∧ vonAmtsWegen 2 = some true ∧ vonAmtsWegen 10 = none ∧
    teilverpachtungFlaechen 3000000 3000000 = true ∧ teilverpachtungFlaechen 3000000 2999999 = false := by decide

end AustrianLawLean.BgldJagdG.Pacht
