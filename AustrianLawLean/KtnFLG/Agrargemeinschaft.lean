import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Agrargemeinschaften, Anteilsrechte, Aufsicht, Satzungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer `10000074`), geltende Fassung, abgerufen am
27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 49 (`LKT40009039`), § 51 (`LKT40015123`), § 93
(`LKT40010336`), § 95 (`LKT40015125`).

Wortlaut (Auszug):

* § 49 Abs 4: „wenn und insoweit die aus dem Anteilsrecht fließenden Nutzungen den ordentlichen Bedarf der
  Stammsitzliegenschaft übersteigen“ und „Für die Gültigkeit eines solchen Beschlusses ist die Zustimmung der Mehrheit der
  Gemeinschaftsmitglieder erforderlich, welche mehr als die Hälfte der Anteile vertritt.“
* § 49 Abs 9: „Das Erfordernis der Genehmigung nach Abs. 7 entfällt, wenn das Flächenausmaß des Trennstückes 2000 m2 nicht
  übersteigt und die Anteilsrechte an der Agrargemeinschaft bei der bisherigen Stammsitzliegenschaft verbleiben.“
* § 51 Abs 3: Beschlüsse, die gegen Gesetze, Plan oder Satzungen „verstoßen und wesentliche Interessen der
  Agrargemeinschaft oder ihrer Mitglieder verletzen, dürfen von der Agrarbehörde von Amts wegen aufgehoben werden“.
* § 93 Abs 1: „Ist eine aus mindestens fünf Mitgliedern bestehende Agrargemeinschaft nicht körperschaftlich eingerichtet“.
* § 93 Abs 4 Satz 2: „bedürfen einer nach Anteilen zu berechnenden Zweidrittelmehrheit der Mitglieder oder eines
  Bescheides der Agrarbehörde“.

## Geltungsbeginn

* § 49 gilt laut RIS in dieser Fassung seit dem 1. Jänner 2014. Der Stand bis 31. Dezember 2013 (`LKT12000598`) stimmt in den
  Abs 4 bis 9 im Wortlaut überein (bis auf ‚Behörde‘); die Funktionen dazu haben keinen Stichtag.
* § 51 Abs 1a und 1b (Sachverwalter) gelten seit dem 16. Dezember 2020; davor (`LKT40009040`) gab es sie nicht, und
  `sachverwalter` gibt `none`.
* § 93 Abs 4 und Abs 1 gelten seit dem 23. Oktober 2015 in dieser Fassung; davor (`LKT40009056`) stand dort derselbe Text,
  zusätzlich ein Abs 2a mit einem Beschwerderecht der überstimmten Minderheit. Abs 2a ist hier nicht modelliert.
* § 95 gilt in dieser Fassung seit dem 16. Dezember 2020; frühere Fassungen sind nicht verglichen.

## Lesarten

* **Beschluss nur bei lit c (§ 49 Abs 4):** Der Satz „und wenn ein zustimmender Beschluß der Vollversammlung vorliegt“ steht
  bei lit c. Der VwGH (unten) beschreibt ihn als ‚weitere Bewilligungsvoraussetzung‘ für diesen Fall. Das Modell verlangt ihn
  nur dort.
* **Mehrheit der Mitglieder mit mehr als der Hälfte der Anteile:** beide Mehrheiten, streng.
* **Zweidrittel:** mindestens zwei Drittel aller Anteile (nicht Köpfe).
* **Einfache Mehrheit (§ 93 Abs 4 Satz 1):** Ob Enthaltungen mitzählen, sagt der Satz nicht: Liegt die Zustimmung nicht über
  der Hälfte aller Anteile, aber über den Gegenstimmen, ist das Ergebnis `offen`.
* **Antrag (§ 49 Abs 4):** Dass der Eigentümer der Stammsitzliegenschaft oder der Erwerber den Antrag stellt, wird
  vorausgesetzt.
* **§ 49 Abs 9:** Die 2000 m² sind eine Grenze mit „nicht übersteigt“.

## Rechtsprechung

* VwGH 26. 1. 2011, 2009/07/0101 (ECLI:AT:VWGH:2011:2009070101.X02): »§ 49 Abs 4 lit c Krnt FlVfLG 1979 regelt den Fall, in
  dem das Anteilsrecht mit einer an der Gemeinschaft bisher nicht beteiligten Liegenschaft verbunden werden soll und sieht in
  diesem Fall eine weitere Bewilligungsvoraussetzung vor, nämlich das Vorliegen eines zustimmenden Beschlusses der
  Vollversammlung.«
* VwGH 29. 1. 2004, 2003/07/0005 (ECLI:AT:VWGH:2004:2003070005.X04): Wird mit dem Anteilsrecht, das an eine nicht beteiligte
  Liegenschaft gehen soll, auch ein Trennstück mitübertragen, bleibt es eine Absonderung nach lit c. Nicht gesondert
  modelliert.
* VwGH 25. 10. 2017, Ra 2017/07/0083 (ECLI:AT:VWGH:2017:RA2017070083.L01): Kein Beschwerderecht einzelner Mitglieder gegen
  die Genehmigung eines Beschlusses über die Satzungen.

## Befunde

* Für die Absonderung an die Gemeinschaft selbst oder an ein anderes Mitglied braucht es keinen Beschluss der
  Vollversammlung als Voraussetzung der Bewilligung (was die Satzung für den Erwerb verlangt, ist nicht geprüft), für die
  Verbindung mit einer neuen Liegenschaft schon (`beschluss_nur_bei_neuer_liegenschaft`).

## Nicht modelliert

* § 47, § 48, § 49 Abs 1 bis 3, 6 (Genehmigung mit Bedingung), Abs 7 Satz 3 (Beschluss bei Teilung) und Abs 8
  (Versagungsgründe der Teilung: Wertungen).
* § 50 (Veräußerung und Belastung): siehe `KtnFLG.Wirkungen.erfordernis`.
* § 51 Abs 1 (Aufsicht), Abs 1b (Enthebung), Abs 2 (Streitschlichtung).
* § 93 Abs 2 (Mindestinhalt der Satzung), Abs 3 (Anordnungen bei kleiner Gemeinschaft); § 95 Abs 3 und 4.

-- Stand der Rechtsprechungssuche: siehe `reviews/2026-12-27-ktnflg-teilung-regelung.md`.
-/

-- Modultabelle: §§ 49, 51, 93, 95 K-FLG (Absonderung von Anteilsrechten, Teilungsgenehmigung, Sachverwalter, Satzungen, Änderung von Plänen) | `beschluss_nur_bei_neuer_liegenschaft`, `teilungsgenehmigung_grenze`, `satzung_ab_fuenf_mitgliedern`, `wichtige_veraenderung_zwei_drittel`

namespace AustrianLawLean.KtnFLG.Agrargemeinschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 49 Abs 4 und 5: Absonderung eines Anteilsrechtes -/

/-- Wohin das abgesonderte Anteilsrecht kommen soll (§ 49 Abs 4 lit a bis c). -/
inductive Ziel where
  /-- lit a: Vereinigung mit dem Anteilsrecht eines anderen Gemeinschaftsmitglieds -/
  | anderesMitglied
  /-- lit b: Erwerb durch die Agrargemeinschaft selbst -/
  | gemeinschaft
  /-- lit c: Verbindung mit einer bisher nicht beteiligten Liegenschaft -/
  | neueLiegenschaft
  deriving DecidableEq

/-- § 49 Abs 4 letzter Satz: Ein Beschluss der Vollversammlung ist gültig, wenn die Mehrheit der Mitglieder zustimmt, die
mehr als die Hälfte der Anteile vertritt. `none` bei unmöglichen Zahlen. -/
def beschlussGueltig (mitglieder zustimmende anteile anteileZustimmende : Nat) : Option Bool :=
  if mitglieder < zustimmende ∨ anteile < anteileZustimmende then none
  else some (decide (mitglieder < 2 * zustimmende ∧ anteile < 2 * anteileZustimmende))

/-- § 49 Abs 4 und 5: Darf die Absonderung bewilligt werden? `ueberschussNutzung`: die Nutzungen übersteigen den
ordentlichen Bedarf der Stammsitzliegenschaft. `zersplitterung` (Abs 5 lit a) und `anderweitig` (Abs 5 lit b) sind
Versagungsgründe (beim Erwerb durch die Gemeinschaft gibt es keine neue Liegenschaft; `anderweitig` ist dort `.nein`).
`beschluss` ist nur bei lit c maßgeblich. „wenn und insoweit“: Der Umfang der Bewilligung (nur der
überschießende Teil) ist nicht Teil des Ergebnisses. „kann … bewilligt werden“: `ja` heißt, die Voraussetzungen sind
erfüllt, nicht dass die Behörde muss. -/
def absonderungBewilligbar (ziel : Ziel) (ueberschussNutzung : Wertung) (beschluss : Wertung)
    (zersplitterung anderweitig : Wertung) : Wertung :=
  Wertung.und ueberschussNutzung
    (Wertung.und (match ziel with | .neueLiegenschaft => beschluss | _ => .ja)
      (Wertung.und zersplitterung.nicht anderweitig.nicht))

theorem beschluss_nur_bei_neuer_liegenschaft :
    absonderungBewilligbar .gemeinschaft .ja .nein .nein .nein = .ja ∧
    absonderungBewilligbar .anderesMitglied .ja .nein .nein .nein = .ja ∧
    absonderungBewilligbar .neueLiegenschaft .ja .nein .nein .nein = .nein := by decide

/-- Ein Versagungsgrund schließt die Bewilligung in jedem Fall aus. -/
theorem versagung_sperrt (z : Ziel) (u b a : Wertung) : absonderungBewilligbar z u b .ja a = .nein := by
  cases z <;> cases u <;> cases b <;> cases a <;> rfl

/-- Ohne Überschuss über den Bedarf keine Bewilligung. -/
theorem ohne_ueberschuss (z : Ziel) (b s a : Wertung) : absonderungBewilligbar z .nein b s a = .nein := by
  cases z <;> cases b <;> cases s <;> cases a <;> rfl

theorem beschluss_grenze_ktn :
    beschlussGueltig 10 6 100 51 = some true ∧ beschlussGueltig 10 5 100 90 = some false ∧
    beschlussGueltig 10 9 100 50 = some false ∧ beschlussGueltig 10 11 100 1 = none := by decide

/-! ## § 49 Abs 9: Teilung einer Stammsitzliegenschaft -/

/-- § 49 Abs 7 und 9: Braucht die Bestimmung in der Teilungsurkunde über die Anteilsrechte die Genehmigung der
Agrarbehörde? Sie entfällt, wenn das Trennstück 2000 m² nicht übersteigt **und** die Anteilsrechte bei der bisherigen
Stammsitzliegenschaft bleiben. -/
def teilungsGenehmigungNoetig (trennstueckM2 : Nat) (anteileBleiben : Bool) : Bool :=
  !(decide (trennstueckM2 ≤ 2000) && anteileBleiben)

theorem teilungsgenehmigung_grenze :
    teilungsGenehmigungNoetig 2000 true = false ∧ teilungsGenehmigungNoetig 2001 true = true ∧
    teilungsGenehmigungNoetig 500 false = true := by decide

/-! ## § 51 Abs 1a und 3: Sachverwalter und Aufhebung von Beschlüssen -/

/-- § 51 Abs 1a: Die Agrarbehörde kann einen Sachverwalter bestellen, wenn die Gemeinschaft trotz Aufforderung keine Organe
wählt, wiederholt entgegen begründetem Vorhalt ihre Aufgaben nicht erfüllt oder dauernd arbeits- oder beschlussunfähig
geworden ist. `some ja`: Die Voraussetzung liegt vor („kann“, Ermessen). Vor dem 16. Dezember 2020 `none`. -/
def sachverwalter (stichtag : Nat) (keineWahl nichtErfuellt unfaehig : Wertung) : Option Wertung :=
  if stichtag < 20201216 then none else some (Wertung.oder keineWahl (Wertung.oder nichtErfuellt unfaehig))

theorem sachverwalter_vor_2020 (a b c : Wertung) : sachverwalter 20201215 a b c = none := by
  simp [sachverwalter]

example : sachverwalter 20201216 .nein .ja .nein = some .ja := by decide
example : sachverwalter 20260101 .nein .nein .nein = some .nein := by decide

/-- § 51 Abs 3: Ein Beschluss der Vollversammlung darf aufgehoben werden, wenn er gegen Gesetz, Plan oder Satzung verstößt
**und** wesentliche Interessen der Gemeinschaft oder ihrer Mitglieder verletzt. -/
def beschlussAufhebbar (verstoss interessenVerletzt : Wertung) : Wertung := Wertung.und verstoss interessenVerletzt

theorem verstoss_allein_genuegt_nicht :
    beschlussAufhebbar .ja .nein = .nein ∧ beschlussAufhebbar .nein .ja = .nein ∧
    beschlussAufhebbar .ja .ja = .ja := by decide

/-! ## § 93: Körperschaftliche Verfassung und Mehrheiten ohne Körperschaft -/

/-- § 93 Abs 1 und 3: Braucht eine nicht körperschaftlich eingerichtete Gemeinschaft Verwaltungssatzungen? Ab fünf
Mitgliedern ja; darunter „in der Regel“ nicht (`offen`). -/
def satzungNoetig (mitglieder : Nat) : Wertung := if 5 ≤ mitglieder then .ja else .offen

theorem satzung_ab_fuenf_mitgliedern : satzungNoetig 5 = .ja ∧ satzungNoetig 4 = .offen := by decide

/-- § 93 Abs 4: Angelegenheiten ohne Körperschaft, ohne abweichende Vereinbarung. `wichtig`: wichtige Veränderungen zur
Erhaltung oder besseren Nutzung. Anteile: alle, dafür, dagegen. Wichtige Veränderung: Zweidrittel aller Anteile oder ein
Bescheid der Agrarbehörde. Ordentliche Verwaltung: ‚Mehrheit der Stimmen‘; mehr als die Hälfte aller Anteile genügt,
nicht mehr Ja als Nein genügt nicht, dazwischen `offen` (ob Enthaltungen zählen, sagt der Satz nicht). `none` bei
unmöglichen Zahlen. -/
def beschlussOhneKoerperschaft (wichtig bescheid : Bool) (anteile dafuer dagegen : Nat) : Option Wertung :=
  if anteile < dafuer + dagegen then none
  else if wichtig then some (Wertung.ofBool (bescheid || decide (0 < anteile ∧ 2 * anteile ≤ 3 * dafuer)))
  else some (if anteile < 2 * dafuer then .ja else if dafuer ≤ dagegen then .nein else .offen)

theorem wichtige_veraenderung_zwei_drittel :
    beschlussOhneKoerperschaft true false 300 200 100 = some .ja ∧
    beschlussOhneKoerperschaft true false 300 199 0 = some .nein ∧
    beschlussOhneKoerperschaft true true 300 0 300 = some .ja ∧
    beschlussOhneKoerperschaft false false 300 151 149 = some .ja ∧
    beschlussOhneKoerperschaft false false 300 150 150 = some .nein ∧
    beschlussOhneKoerperschaft false false 100 40 30 = some .offen ∧
    beschlussOhneKoerperschaft false true 300 200 101 = none := by decide

/-- Wer die Zweidrittelmehrheit hat, hat auch die einfache Mehrheit. -/
theorem zwei_drittel_auch_einfach (b : Bool) (n d g : Nat) (hn : 0 < n) (hg : d + g ≤ n) (h : 2 * n ≤ 3 * d) :
    beschlussOhneKoerperschaft false b n d g = some .ja := by
  have h1 : ¬ n < d + g := by omega
  have h2 : n < 2 * d := by omega
  simp [beschlussOhneKoerperschaft, h1, h2]

example : beschlussOhneKoerperschaft false false 300 200 50 = some .ja :=
  zwei_drittel_auch_einfach false 300 200 50 (by decide) (by decide) (by decide)

/-! ## § 95 Abs 1 und 2: Änderung von Regelungsplänen -/

/-- Wer beantragt oder sich beschwert (§ 95). -/
inductive Person where
  /-- der Obmann auf Grund eines satzungsgemäßen Beschlusses der Vollversammlung -/
  | obmannMitBeschluss
  /-- ein Anteilsberechtigter, der den Antrag nicht gestellt hat -/
  | anteilsberechtigter
  /-- der Anteilsberechtigte, der den Antrag gestellt hat -/
  | antragsteller
  /-- die Agrargemeinschaft selbst -/
  | gemeinschaft
  deriving DecidableEq

/-- § 95 Abs 1: Antragsberechtigung. Körperschaftlich nur der Obmann mit Beschluss, sonst jeder Anteilsberechtigte.
`antragsteller` steht für einen Anteilsberechtigten, der den Antrag stellt. -/
def antragsberechtigt (stichtag : Nat) (koerperschaftlich : Bool) (wer : Person) : Option Bool :=
  if stichtag < 20201216 then none
  else some (match wer with
    | .obmannMitBeschluss => koerperschaftlich
    | .anteilsberechtigter | .antragsteller => !koerperschaftlich
    | .gemeinschaft => false)

/-- Art des Bescheids (§ 95 Abs 2). -/
inductive Bescheid where
  /-- Antrag abgelehnt -/
  | ablehnung
  /-- Antrag genehmigt -/
  | genehmigung
  /-- Plan von Amts wegen geändert -/
  | vonAmtsWegen
  deriving DecidableEq

/-- § 95 Abs 2: Beschwerde an das Landesverwaltungsgericht. `none`: Stichtag vor dem 16. Dezember 2020 oder ein Fall, den
der Absatz nicht nennt. Mit körperschaftlicher Einrichtung haben Mitglieder gegen die Genehmigung eines Antrags des Obmanns
kein Beschwerderecht. -/
def beschwerderecht (stichtag : Nat) (koerperschaftlich : Bool) (b : Bescheid) (wer : Person) : Option Bool :=
  if stichtag < 20201216 then none
  else match b, wer with
    | .ablehnung, .antragsteller => some (!koerperschaftlich)
    | .ablehnung, .obmannMitBeschluss => some koerperschaftlich
    | .ablehnung, .anteilsberechtigter => some false
    | .genehmigung, .anteilsberechtigter => some (!koerperschaftlich)
    | .genehmigung, .antragsteller => none
    | .genehmigung, .gemeinschaft => none
    | .genehmigung, .obmannMitBeschluss => none
    | .vonAmtsWegen, .anteilsberechtigter => some true
    | .vonAmtsWegen, .antragsteller => some true
    | .vonAmtsWegen, .gemeinschaft => some koerperschaftlich
    | .vonAmtsWegen, .obmannMitBeschluss => none
    | .ablehnung, .gemeinschaft => none

/-- Wer nach Abs 1 nicht antragsberechtigt ist, hat gegen die Ablehnung kein Beschwerderecht als Antragsteller. -/
theorem ablehnung_nur_berechtigter (k : Bool) :
    beschwerderecht 20260101 k .ablehnung .antragsteller = antragsberechtigt 20260101 k .antragsteller := by
  cases k <;> decide

theorem kein_beschwerderecht_gegen_genehmigten_beschluss_mit_koerperschaft :
    beschwerderecht 20260101 true .genehmigung .anteilsberechtigter = some false := by decide

theorem beschwerderecht_genehmigung_ohne_koerperschaft :
    beschwerderecht 20260101 false .genehmigung .anteilsberechtigter = some true := by decide

theorem antrag_nur_obmann :
    antragsberechtigt 20260101 true .anteilsberechtigter = some false ∧
    antragsberechtigt 20260101 true .obmannMitBeschluss = some true ∧
    antragsberechtigt 20260101 false .antragsteller = some true ∧
    antragsberechtigt 20201215 false .antragsteller = none := by decide

example : beschwerderecht 20260101 true .vonAmtsWegen .anteilsberechtigter = some true := by decide

end AustrianLawLean.KtnFLG.Agrargemeinschaft
