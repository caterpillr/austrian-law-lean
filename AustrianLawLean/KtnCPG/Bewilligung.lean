/-!
# Kärntner Campingplatzgesetz (K-CPG): Bewilligungspflicht, Frist für die Fertigstellungsanzeige und Strafrahmen (§ 1 Abs 1, § 10, § 14 Abs 1, § 15 Abs 1 K-CPG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 14. Dezember 2026, CC BY 4.0. Kärntner Campingplatzgesetz – K-CPG (Gesetzesnummer `10000040`), LGBl Nr 143/1970, zuletzt geändert durch LGBl Nr 48/2021. Dokumentnummern: § 1 (`LKT40015697`, ab 1. Juni 2021), § 10 (`LKT40006656`, ab 1. Oktober 2011), § 14 (`LKT40014865`, ab 1. August 2020), § 15 (`LKT40014866`, ab 1. August 2020).

Zitate:
* **§ 1 Abs 1 K-CPG:** „Campingplätze, die für die Aufnahme von mehr als zehn Campinggästen bestimmt sind, dürfen nur mit Bewilligung der Bezirksverwaltungsbehörde errichtet werden.“
* **§ 10 Abs 1 K-CPG:** „Die Bewilligung zur Errichtung wird unwirksam, wenn nicht binnen zwei Jahren nach ihrer Rechtskraft die Fertigstellung des Campingplatzes (§ 11 Abs. 2) angezeigt wird.“
* **§ 10 Abs 2 K-CPG:** „Die Wirksamkeit der Errichtungsbewilligung ist auf schriftlichen Antrag höchstens zwei Mal um jeweils zwei Jahre zu verlängern, wenn in der Zwischenzeit kein Versagungsgrund eingetreten ist.“
* **§ 14 Abs 1 K-CPG:** „Die Bezirksverwaltungsbehörde hat die Campingplätze mindestens alle fünf Jahre vor Beginn der Hauptsaison daraufhin zu überprüfen, ob ihre Beschaffenheit und ihre Einrichtungen den Erfordernissen dieses Gesetzes und der Bewilligung entsprechen.“
* **§ 15 Abs 1 K-CPG (Schluss nach lit a bis g):** „… begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis 2.500 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 im RIS (VwGH und Landesverwaltungsgerichte, Suchwort ‚Campingplatz‘). Einschlägig für Kärnten ist VwGH 7. Dezember 2011, 2011/06/0159 (Rechtssatz, RIS-Dokument `JWR_2011060159_20111207X01`; die gespeicherte RIS-Seite des Rechtssatzes nennt keinen ECLI), mit dem Satz: »Ein Campingplatz ist eine touristische Einrichtung, in der, wie in touristischen Beherbergungsbetrieben überhaupt, ein Gast typischerweise eine gewisse Zeit, jedenfalls länger als 24 Stunden verweilen darf. Dazu sind auch von Gesetzes wegen (im Campingplatzgesetz) bestimmte Infrastruktureinrichtungen vorgeschrieben.« Diese Auslegung des Begriffs „Campingplatz“ geht über den Wortlaut von § 1 hinaus; das Modell nimmt sie nicht auf. Die RS-Nummer dieser Entscheidung wurde nicht geprüft. Zu § 10 keine Entscheidung gefunden (zu § 14 siehe `KtnCPG.Betrieb`).

## Befunde

* **Die Grenze liegt bei elf Gästen (`bewilligung_grenze`):** Zehn Campinggäste brauchen keine Bewilligung nach § 1 Abs 1, elf schon. Mehr Gäste verlangen nie weniger (`bewilligung_monoton`).
* **Die Frist für die Fertigstellungsanzeige ist nach oben begrenzt (`dauer_grenzen`, `dauer_hoechstens_sechs`):** Die Bewilligung wird unwirksam, wenn die Fertigstellung nicht binnen zwei Jahren nach Rechtskraft angezeigt wird (§ 10 Abs 1); mit der ersten Verlängerung sind es vier, mit der zweiten sechs Jahre; eine dritte gibt es nicht. Die Frist ist also nie länger als sechs Jahre. Wer die Fertigstellung rechtzeitig anzeigt, verliert die Bewilligung nicht nach § 10; § 10 begrenzt die Frist für die Anzeige, nicht die Geltung einer verwirklichten Bewilligung.
* **Eine dritte Verlängerung gibt es nicht (`dauer_none_ab_drei`):** Ab drei Verlängerungen liefert das Modell keine Dauer (`none`), nicht „unbegrenzt“; der Satz folgt aus der Definition (ausgewiesen).

**Annahmen (Lesarten):** (1) „binnen zwei Jahren nach ihrer Rechtskraft“ wird als Frist in ganzen Jahren gelesen; die Zeitberechnung nach dem ABGB ist nicht modelliert. (2) „Mehr als zehn Campinggäste“ heißt: die Zahl der Gäste, für die der Platz bestimmt ist (Bestimmung, nicht die tatsächliche Belegung). (3) Das Modell kennt die Verlängerung nur als Zahl, nicht den Versagungsgrund.

## Nicht modelliert

Die §§ 2, 3 und 6 bis 11 stehen in `KtnCPG.Verfahren`, die Abstellplätze, Betreiberpflichten, Platzordnung und Überprüfung
(§§ 1 Abs 5 und 6, 5a, 12 bis 14) in `KtnCPG.Betrieb`, die Strafen und Sperren (§§ 15, 17) in `KtnCPG.Strafen`.
`naechsteUeberpruefungSpaetestens` hier rechnet nur mit der Fünfjahresfrist seit 1. August 2020. Die Ausstattung nach §§ 4 und 5
ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 1, 10, 14 Abs 1, 15 Abs 1 K-CPG, VwGH 2011/06/0159 | `bewilligung_grenze`, `bewilligung_monoton`, `dauer_grenzen`, `dauer_hoechstens_sechs`, `strafe_grenze`

namespace AustrianLawLean.KtnCPG.Bewilligung

/-! ## Bewilligungspflicht (§ 1 Abs 1) -/

/-- § 1 Abs 1: Bewilligungspflicht für Campingplätze, die für mehr als zehn Campinggäste bestimmt sind. -/
def bewilligungspflichtig (gaeste : Nat) : Bool :=
  decide (10 < gaeste)

theorem bewilligung_grenze :
    bewilligungspflichtig 10 = false ∧ bewilligungspflichtig 11 = true := by
  decide

theorem bewilligung_monoton (a b : Nat) (h : a ≤ b) (ha : bewilligungspflichtig a = true) :
    bewilligungspflichtig b = true := by
  unfold bewilligungspflichtig at *
  simp at *
  omega

/-! ## Frist für die Fertigstellungsanzeige (§ 10, Überschrift im Gesetz: „Gültigkeitsdauer der Bewilligung“) -/

/-- § 10 Abs 1 und 2: die Frist in Jahren ab Rechtskraft, binnen der die Fertigstellung angezeigt sein muss, damit die Bewilligung nicht unwirksam wird: zwei Jahre, dazu höchstens zwei Verlängerungen um je zwei Jahre (Lesart: ganze Jahre). `none`, wenn schon mehr als zwei Verlängerungen verlangt werden. Die Geltung der Bewilligung nach rechtzeitiger Anzeige begrenzt § 10 nicht. -/
def wirksamkeitsdauerJahre (verlaengerungen : Nat) : Option Nat :=
  if verlaengerungen ≤ 2 then some (2 + 2 * verlaengerungen) else none

theorem dauer_grenzen :
    wirksamkeitsdauerJahre 0 = some 2 ∧ wirksamkeitsdauerJahre 1 = some 4 ∧
      wirksamkeitsdauerJahre 2 = some 6 := by
  decide

theorem dauer_none_ab_drei (v : Nat) (h : 3 ≤ v) : wirksamkeitsdauerJahre v = none := by
  have hv : ¬ (v ≤ 2) := by omega
  unfold wirksamkeitsdauerJahre
  simp [hv]

theorem dauer_hoechstens_sechs (v d : Nat) (h : wirksamkeitsdauerJahre v = some d) : d ≤ 6 := by
  unfold wirksamkeitsdauerJahre at h
  split at h
  · injection h with h'
    omega
  · simp at h

/-! ## Überprüfung (§ 14 Abs 1) -/

/-- § 14 Abs 1: die nächste Überprüfung spätestens fünf Jahre nach der letzten (ausgewiesen: Rechnung aus dem Wortlaut). -/
def naechsteUeberpruefungSpaetestens (letzteJahr : Nat) : Nat :=
  letzteJahr + 5

theorem ueberpruefung_fuenf : naechsteUeberpruefungSpaetestens 2026 = 2031 := by
  decide

/-! ## Strafrahmen (§ 15 Abs 1) -/

/-- § 15 Abs 1: Geldstrafe bis 2 500 Euro (nach oben begrenzt, keine Untergrenze). -/
def strafeImRahmen (euro : Nat) : Bool :=
  decide (euro ≤ 2500)

theorem strafe_grenze : strafeImRahmen 2500 = true ∧ strafeImRahmen 2501 = false := by
  decide

/-- Beispiel: Ein Platz für zwölf Gäste braucht eine Bewilligung; mit einer Verlängerung muss die Fertigstellung binnen vier Jahren nach Rechtskraft angezeigt sein, eine Strafe von 2 000 Euro bleibt im Rahmen. -/
theorem beispiel_zwoelf :
    bewilligungspflichtig 12 = true ∧ wirksamkeitsdauerJahre 1 = some 4 ∧
      strafeImRahmen 2000 = true := by
  decide

/-! ## Die allgemeinen Sätze an Zahlen -/

/-- Ein Platz für 40 Gäste ist bewilligungspflichtig, weil es schon einer für elf ist (`bewilligung_monoton`). -/
example : bewilligungspflichtig 40 = true := bewilligung_monoton 11 40 (by decide) (by decide)

/-- Eine vierte Verlängerung gibt es nicht (`dauer_none_ab_drei`), und mit einer Verlängerung liegt die Frist (vier Jahre) unter sechs (`dauer_hoechstens_sechs`). -/
example : wirksamkeitsdauerJahre 4 = none ∧ 4 ≤ 6 :=
  ⟨dauer_none_ab_drei 4 (by decide), dauer_hoechstens_sechs 1 4 (by decide)⟩

end AustrianLawLean.KtnCPG.Bewilligung
