/-!
# Kärntner Campingplatzgesetz (K-CPG): Bewilligungspflicht, Gültigkeitsdauer und Strafrahmen (§ 1 Abs 1, § 10, § 14 Abs 1, § 15 Abs 1 K-CPG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 14. Dezember 2026, CC BY 4.0. Kärntner Campingplatzgesetz – K-CPG (Gesetzesnummer `10000040`), LGBl Nr 143/1970, zuletzt geändert durch LGBl Nr 48/2021. Dokumentnummern: § 1 (`LKT40015697`, ab 1. Juni 2021), § 10 (`LKT40006656`, ab 1. Oktober 2011), § 14 (`LKT40014865`, ab 1. August 2020), § 15 (`LKT40014866`, ab 1. August 2020).

Zitate:
* **§ 1 Abs 1 K-CPG:** „Campingplätze, die für die Aufnahme von mehr als zehn Campinggästen bestimmt sind, dürfen nur mit Bewilligung der Bezirksverwaltungsbehörde errichtet werden.“
* **§ 10 Abs 1 K-CPG:** „Die Bewilligung zur Errichtung wird unwirksam, wenn nicht binnen zwei Jahren nach ihrer Rechtskraft die Fertigstellung des Campingplatzes (§ 11 Abs. 2) angezeigt wird.“
* **§ 10 Abs 2 K-CPG:** „Die Wirksamkeit der Errichtungsbewilligung ist auf schriftlichen Antrag höchstens zwei Mal um jeweils zwei Jahre zu verlängern, wenn in der Zwischenzeit kein Versagungsgrund eingetreten ist.“
* **§ 14 Abs 1 K-CPG:** „Die Bezirksverwaltungsbehörde hat die Campingplätze mindestens alle fünf Jahre vor Beginn der Hauptsaison daraufhin zu überprüfen, ob ihre Beschaffenheit und ihre Einrichtungen den Erfordernissen dieses Gesetzes und der Bewilligung entsprechen.“
* **§ 15 Abs 1 K-CPG (Schluss nach lit a bis g):** „… begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis 2.500 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 im RIS (VwGH und Landesverwaltungsgerichte, Suchwort „Campingplatz“). Einschlägig für Kärnten ist VwGH 7. Dezember 2011, 2011/06/0159, mit dem Satz: „Ein Campingplatz ist eine touristische Einrichtung, in der, wie in touristischen Beherbergungsbetrieben überhaupt, ein Gast typischerweise eine gewisse Zeit, jedenfalls länger als 24 Stunden verweilen darf. Dazu sind auch von Gesetzes wegen (im Campingplatzgesetz) bestimmte Infrastruktureinrichtungen vorgeschrieben.“ Diese Auslegung des Begriffs „Campingplatz“ geht über den Wortlaut von § 1 hinaus; das Modell nimmt sie nicht auf. Die RS-Nummer dieser Entscheidung wurde nicht geprüft. Zu § 10 und § 14 keine Entscheidung gefunden.

## Befunde

* **Die Grenze liegt bei elf Gästen (`bewilligung_grenze`):** Zehn Campinggäste brauchen keine Bewilligung nach § 1 Abs 1, elf schon. Mehr Gäste verlangen nie weniger (`bewilligung_monoton`).
* **Die Gültigkeit ist nach oben begrenzt (`dauer_grenzen`, `dauer_hoechstens_sechs`):** Ohne Verlängerung zwei Jahre, nach der ersten Verlängerung vier, nach der zweiten sechs; eine dritte gibt es nicht. Die Gültigkeitsdauer ist also nie länger als sechs Jahre.
* **Das Modell verlangt ein Ergebnis, wo das Gesetz eines verlangt (`dauer_none_ab_drei`):** Nach drei Verlängerungen sagt das Modell „keine Dauer“ (`none`), nicht „unbegrenzt“.

**Annahmen (Lesarten):** (1) „binnen zwei Jahren nach ihrer Rechtskraft“ wird als Frist in ganzen Jahren gelesen; die Zeitberechnung nach dem ABGB ist nicht modelliert. (2) „Mehr als zehn Campinggäste“ heißt: die Zahl der Gäste, für die der Platz bestimmt ist (Bestimmung, nicht die tatsächliche Belegung). (3) Das Modell kennt die Verlängerung nur als Zahl, nicht den Versagungsgrund.

## Nicht modelliert

Die Pflichten der Bewilligung nach § 9 (Höchstzahl der Gäste, Waschanlagen, Löschgeräte), das Ansuchen und die mündliche Verhandlung (§§ 6 bis 8), die Fertigstellungsanzeige und Überprüfung (§ 11), die Abstellplätze für motorisierte mobile Unterkünfte (§ 1 Abs 5 und 6, § 5a), die Platzordnung (§ 13), die Sperre nach § 15 Abs 2 und die Mitwirkung der Bundespolizei (§ 17). Die Ausstattung nach §§ 2 bis 5 ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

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

/-! ## Gültigkeitsdauer (§ 10) -/

/-- § 10 Abs 1 und 2: zwei Jahre nach Rechtskraft, dazu höchstens zwei Verlängerungen um je zwei Jahre (Lesart: ganze Jahre). `none`, wenn schon mehr als zwei Verlängerungen verlangt werden. -/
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

/-- Beispiel: Ein Platz für zwölf Gäste braucht eine Bewilligung; eine Bewilligung mit einer Verlängerung gilt vier Jahre, eine Strafe von 2 000 Euro bleibt im Rahmen. -/
theorem beispiel_zwoelf :
    bewilligungspflichtig 12 = true ∧ wirksamkeitsdauerJahre 1 = some 4 ∧
      strafeImRahmen 2000 = true := by
  decide

end AustrianLawLean.KtnCPG.Bewilligung
