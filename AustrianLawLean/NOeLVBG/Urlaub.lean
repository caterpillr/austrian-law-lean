import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ LVBG: Ausmaß des Erholungsurlaubs (§§ 43, 44, 71 Abs 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am
25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 43 (`LNO40071284`), § 44
(`LNO40074312`, in Kraft seit 10. Dezember 2024), § 71 Abs 11 (`LNO40085439`).

Zitate:
* **§ 43 Abs 1**: „Dem Vertragsbediensteten gebührt in jedem Kalenderjahr (Urlaubsjahr) ein Erholungsurlaub.“
* **§ 44 Abs 1**: „bis zum vollendeten 43. Lebensjahr 200 Arbeitsstunden; 2. ab dem vollendeten 43. Lebensjahr 240 Arbeitsstunden.“
* **§ 44 Abs 2**: „Für begünstigte behinderte Vertragsbedienstete erhöht sich das Urlaubsausmaß gemäß Abs. 1 um 40 Arbeitsstunden.“
* **§ 44 Abs 3**: „Der Anspruch auf das höhere Urlaubsausmaß ist bereits gegeben, wenn im Urlaubsjahr die Voraussetzung für das höhere
  Urlaubsausmaß eintritt.“
* **§ 44 Abs 4**: „Für das Urlaubsjahr, in dem das Dienstverhältnis begründet wurde, beträgt der Urlaubsanspruch für jeden begonnenen
  Monat der Dienstleistung ein Zwölftel des jährlichen Ausmaßes.“ Bei Sonderurlaub ohne Bezüge, Familienhospiz, Pflegefreistellung
  für behinderte Kinder oder Angehörige, Begleitung bei Rehabilitation oder Präsenz-, Ausbildungs- oder Zivildienst „ist der
  Erholungsurlaub, soweit er noch nicht verbraucht worden ist, um den Anteil zu kürzen“; „Bei einer Einberufung zu einem
  kurzfristigen Präsenz-, Ausbildungs- oder Zivildienst tritt eine Verkürzung des Urlaubsanspruches nur dann ein, wenn die Zeit
  dieser Einberufung im Urlaubsjahr 30 Tage übersteigt.“; „Die sich bei diesen Berechnungen ergebenden Bruchteile von
  Urlaubsstunden werden auf volle Urlaubsstunden aufgerundet.“
* **§ 71 Abs 11**: „Auf Vertragsbedienstete, die vor dem der Kundmachung der Fassung LGBl. 2300–47 nächstfolgenden Monatsersten in
  ein Dienstverhältnis zum Land Niederösterreich eingetreten sind, sind die bis zur genannten Fassung geltenden Regelungen der
  §§ 44 und 71 Abs. 3 über das Ausmaß des Erholungsurlaubes weiterhin anzuwenden, sofern nicht ein Antrag gemäß § 71 Abs. 14
  gestellt wird.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen nehmen das Urlaubsjahr und geben vor 2025 `none`: Die Fassung mit der Kürzung wegen Begleitung bei
Rehabilitation gilt seit 10. Dezember 2024; frühere Fassungen kürzen aus weniger Gründen. Für Bedienstete des § 71 Abs 11 (Eintritt
vor dem 1. Juli 2011, weil LGBl. 2300-47 am 20. Juni 2011 kundgemacht wurde (RIS, Landesgesetzblätter), ohne Antrag nach Abs 14)
gelten ältere, im RIS nicht konsolidierte Regeln: Die Funktionen geben `none`. Ob jemand darunter fällt, ist eine Eingabe. Die reinen Rechenschritte `kuerzendeTage` und
`nachKuerzung` haben keinen Stichtag.

## Rechtsprechung

Abgefragt am 25. 12. 2026 mit ‚NÖ LVBG‘ (Justiz sieben, Vwgh zwei Rechtssätze): keiner zu §§ 43 oder 44.

## Befunde

* **Der höhere Urlaub gilt schon im Jahr des 43. Geburtstags** (`hoehe_grenze_43`), auch wenn dieser am 31. Dezember liegt.
* **Im Eintrittsjahr wird aufgerundet**: ein begonnener Monat gibt bei 200 Stunden 17 Stunden (`eintrittsjahr_beispiel`).
* **Was schon genommen ist, bleibt** (`kuerzung_nie_unter_verbraucht`); wie der Rest gekürzt wird, ist bei teilweise verbrauchtem
  Urlaub offen (`kuerzung_beispiele_noelvbg`).

## Lesarten

* ‚Vollendetes 43. Lebensjahr im Urlaubsjahr‘ heißt: Der 43. Geburtstag fällt in das Urlaubsjahr oder davor; bei Geburtstag am
  1. Jänner ist das Jahr davor offen.
* Die Aufrundung gilt auch für das Zwölftel des Eintrittsjahres und wird am Ergebnis, nicht an der Kürzung, vorgenommen.
* Ob der ganze Jahresanspruch oder nur der unverbrauchte Teil gekürzt wird, ist offen (`nachKuerzung`).
* Die Kürzung wird nach Kalendertagen gerechnet (Tage der Zeit zu den Tagen des Kalenderjahres).
* Treffen Eintrittsjahr und Kürzung zusammen, wird die Kürzung nicht gerechnet (`none`).

## Nicht modelliert

* § 43 Abs 2 (Mindestteil 80 Stunden; er verweist für Teilbeschäftigte auf § 44 Abs 9, den es im geltenden § 44 nicht gibt), Abs 3
  bis 6 (Vorgriff, Krankheit, Festlegung, Rückberufung), Abs 7 (Verfall zum 31. Dezember des zweiten Folgejahres,
  Verschiebung bei Karenz) und Abs 8.
* § 46 (sinngemäße Anwendung des 10. Abschnitts NÖ LBG, etwa Erwerb zusätzlichen Urlaubs): Das Ausmaß ist ohne solche Zusätze.
* § 44 Abs 5 (Kindergartendienst: Verweis auf § 47 Abs 5 NÖ LBG), Abs 6 (Teilbeschäftigte: ‚der ihrer Arbeitszeit entsprechende
  Teil‘, ohne Rundungsregel), § 45 (Urlaubsabgeltung nach § 93 NÖ LBG).
-/

-- Modultabelle: §§ 43, 44, 71 Abs 11 NÖ LVBG (Erholungsurlaub: Ausmaß, Eintrittsjahr, Kürzung) | `hoehe_grenze_43`, `eintrittsjahr_beispiel`, `kuerzung_nie_unter_verbraucht`

namespace AustrianLawLean.NOeLVBG.Urlaub

open AustrianLawLean.Grundlagen (Datum)

/-- Erstes Urlaubsjahr, für das die modellierte Fassung das ganze Jahr gilt. -/
def erstesJahr : Nat := 2025

/-- Angaben zum Urlaubsanspruch. Alle Angaben sind Tatsachen. -/
structure Person where
  /-- Geburtstag. -/
  geburt : Datum
  /-- Begünstigte Behinderte (Abs 2)? -/
  beguenstigtBehindert : Bool
  /-- Fällt unter § 71 Abs 11 (Eintritt vor dem 1. Juli 2011, kein Antrag nach Abs 14 bis 31. Dezember 2012)? -/
  altregelung : Bool

/-- § 44 Abs 1 bis 3: das jährliche Ausmaß in Arbeitsstunden bei Vollbeschäftigung. -/
def jahresstunden (p : Person) (stichtagsjahr : Nat) : Option Nat :=
  if stichtagsjahr < erstesJahr ∨ p.altregelung then none
  else if p.geburt.monat = 1 ∧ p.geburt.tag = 1 ∧ stichtagsjahr = p.geburt.jahr + 42 then none
  else some ((if p.geburt.jahr + 43 ≤ stichtagsjahr then 240 else 200) + (if p.beguenstigtBehindert then 40 else 0))

/-- Beispielperson, geboren am 15. Dezember 1984: der 43. Geburtstag fällt in das Jahr 2027. -/
def beispielPerson : Person := ⟨⟨1984, 12, 15⟩, false, false⟩

/-- Schon im Jahr des 43. Geburtstags 240 Stunden, davor 200; behindert plus 40; vor 2025 und bei der Altregelung `none`. -/
theorem hoehe_grenze_43 :
    jahresstunden beispielPerson 2026 = some 200 ∧ jahresstunden beispielPerson 2027 = some 240 ∧
    jahresstunden { beispielPerson with beguenstigtBehindert := true } 2027 = some 280 ∧
    jahresstunden beispielPerson 2024 = none ∧ jahresstunden { beispielPerson with altregelung := true } 2027 = none := by decide

/-- Geburtstag am 1. Jänner: Das Lebensjahr ist schon mit Ablauf des 31. Dezember davor vollendet oder erst am Geburtstag selbst,
daher ist das Jahr davor offen (`none`); am 2. Jänner Geborene sind eindeutig. -/
theorem erster_jaenner :
    jahresstunden { beispielPerson with geburt := ⟨1984, 1, 1⟩ } 2026 = none ∧
    jahresstunden { beispielPerson with geburt := ⟨1984, 1, 1⟩ } 2027 = some 240 ∧
    jahresstunden { beispielPerson with geburt := ⟨1984, 1, 1⟩ } 2025 = some 200 ∧
    jahresstunden { beispielPerson with geburt := ⟨1984, 1, 2⟩ } 2026 = some 200 := by decide

/-- Ein späteres Urlaubsjahr gibt nie weniger Stunden (ab 2025, ohne Altregelung). -/
theorem jahresstunden_monoton (p : Person) (a b x y : Nat) (h : a ≤ b)
    (ha : jahresstunden p a = some x) (hb : jahresstunden p b = some y) : x ≤ y := by
  have wert : ∀ j z, jahresstunden p j = some z →
      z = (if p.geburt.jahr + 43 ≤ j then 240 else 200) + (if p.beguenstigtBehindert then 40 else 0) := by
    intro j z hz
    unfold jahresstunden at hz
    split at hz
    · simp at hz
    · split at hz
      · simp at hz
      · exact (Option.some.inj hz).symm
  have key : (if p.geburt.jahr + 43 ≤ a then 240 else 200) ≤ (if p.geburt.jahr + 43 ≤ b then 240 else (200 : Nat)) := by
    split <;> split <;> omega
  rw [wert a x ha, wert b y hb]
  omega

example : (200 : Nat) ≤ 240 :=
  jahresstunden_monoton beispielPerson 2026 2027 200 240 (by omega) (by decide) (by decide)

/-- § 44 Abs 4 Satz 1 und letzter Satz: Anspruch im Eintrittsjahr, `monate` begonnene Monate der Dienstleistung (eins bis zwölf),
Zwölftel aufgerundet (Lesart). `none` bei unmöglicher Zahl der Monate. -/
def eintrittsjahr (p : Person) (jahr monate : Nat) : Option Nat :=
  if monate = 0 ∨ 12 < monate then none else (jahresstunden p jahr).map (fun s => (s * monate + 11) / 12)

/-- Ein begonnener Monat: 17 von 200 Stunden; sechs Monate: 100; zwölf: 200; null oder mehr als zwölf gibt es nicht. -/
theorem eintrittsjahr_beispiel :
    eintrittsjahr beispielPerson 2026 1 = some 17 ∧ eintrittsjahr beispielPerson 2026 6 = some 100 ∧
    eintrittsjahr beispielPerson 2026 12 = some 200 ∧ eintrittsjahr beispielPerson 2026 13 = none ∧
    eintrittsjahr beispielPerson 2026 0 = none := by decide

/-- Kürzungsgrund. -/
inductive Grund where
  /-- Sonderurlaub ohne Bezüge, Familienhospiz, Pflege- oder Rehabilitationsfreistellung, längerer Präsenz-, Ausbildungs- oder
  Zivildienst. -/
  | freistellung
  /-- Kurzfristige Einberufungen (mehrere zusammengerechnet). -/
  | kurzfristigeEinberufung
  deriving DecidableEq, Repr

/-- § 44 Abs 4 (Kürzung): Tage, die kürzen. Kurzfristige Einberufungen nur, wenn sie zusammen 30 Tage übersteigen. -/
def kuerzendeTage (g : Grund) (tage : Nat) : Nat :=
  match g with
  | .freistellung => tage
  | .kurzfristigeEinberufung => if 30 < tage then tage else 0

/-- 30 Tage kurzfristige Einberufung kürzen nicht, 31 Tage ganz. -/
theorem kurzfristig_grenze :
    kuerzendeTage .kurzfristigeEinberufung 30 = 0 ∧ kuerzendeTage .kurzfristigeEinberufung 31 = 31 ∧
    kuerzendeTage .freistellung 1 = 1 := by decide

/-- § 44 Abs 4, erste Lesart: Der Jahresanspruch wird anteilig gekürzt und aufgerundet, das Verbrauchte bleibt. `anspruch`
Stunden im Jahr, `verbraucht` schon genommen, `tage` kürzende Tage, `jahrestage` 365 oder 366. -/
def kuerzungGesamt (anspruch verbraucht tage jahrestage : Nat) : Nat :=
  max verbraucht ((anspruch * (jahrestage - tage) + (jahrestage - 1)) / jahrestage)

/-- § 44 Abs 4, zweite Lesart: Nur der unverbrauchte Teil wird anteilig gekürzt und aufgerundet. -/
def kuerzungRest (anspruch verbraucht tage jahrestage : Nat) : Nat :=
  verbraucht + ((anspruch - verbraucht) * (jahrestage - tage) + (jahrestage - 1)) / jahrestage

/-- Verbleibender Anspruch nach der Kürzung. Der Wortlaut („soweit er noch nicht verbraucht worden ist“) trägt beide Lesarten:
Stimmen sie überein, steht das Ergebnis fest, sonst ist es offen (`none`). `none` auch bei unmöglichen Eingaben (mehr verbraucht
als Anspruch, mehr Tage als das Jahr hat, Jahr ohne 365 oder 366 Tage). -/
def nachKuerzung (anspruch verbraucht tage jahrestage : Nat) : Option Nat :=
  if anspruch < verbraucht ∨ jahrestage < tage ∨ (jahrestage ≠ 365 ∧ jahrestage ≠ 366) then none else
  let a := kuerzungGesamt anspruch verbraucht tage jahrestage
  if a = kuerzungRest anspruch verbraucht tage jahrestage then some a else none

/-- Schon verbrauchter Urlaub bleibt: Keine der beiden Lesarten geht unter das Verbrauchte. -/
theorem kuerzung_nie_unter_verbraucht (a v t j : Nat) : v ≤ kuerzungGesamt a v t j ∧ v ≤ kuerzungRest a v t j :=
  ⟨Nat.le_max_left _ _, Nat.le_add_right _ _⟩

/-- 200 Stunden, 73 von 365 Tagen Freistellung, nichts verbraucht: 160 Stunden. Mit 100 verbrauchten gehen die Lesarten auseinander
(160 oder 180). Ein Tag Freistellung kostet 200 Stunden nichts (Aufrundung). -/
theorem kuerzung_beispiele_noelvbg :
    nachKuerzung 200 0 73 365 = some 160 ∧ nachKuerzung 200 100 73 365 = none ∧ kuerzungGesamt 200 100 73 365 = 160 ∧
    kuerzungRest 200 100 73 365 = 180 ∧ nachKuerzung 200 0 1 365 = some 200 ∧ nachKuerzung 240 0 365 365 = some 0 ∧
    nachKuerzung 200 201 0 365 = none ∧ nachKuerzung 200 200 0 365 = some 200 ∧ nachKuerzung 200 0 366 365 = none ∧
    nachKuerzung 200 0 366 366 = some 0 ∧ nachKuerzung 200 0 0 364 = none := by decide

end AustrianLawLean.NOeLVBG.Urlaub
