import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Wohnbauförderungsgesetz 2018: Grundsätze der Förderung (§ 4 Abs 1 Z 1, 5, 6)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Wohnbauförderungsgesetz 2018 (Gesetzesnummer 20001187),
abgefragt am 14. Dezember 2026. § 4 in der Fassung ab 1. September 2018 (Dokumentnummer `LBG40020306`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 4 Abs 1 (Einleitung, `LBG40020306`):** „Unbeschadet der in den Richtlinien (§ 16) jeweils festgelegten
  Förderkriterien dürfen Förderungen nur unter Einhaltung folgender Grundsätze gewährt werden:“
* **§ 4 Abs 1 Z 1:** „Die Finanzierung des Bauvorhabens muss gesichert sein.“
* **§ 4 Abs 1 Z 5:** „Die Förderungswerberin oder der Förderungswerber hat Eigenmittel in der Höhe von zumindest 10%
  der Gesamtbaukosten aufzubringen.“
* **§ 4 Abs 1 Z 6:** „Grundsätzlich dürfen pro Wohneinheit nur höchstens zwei laufende Förderungsdarlehen bestehen.
  Ausgenommen davon sind Darlehen aus berücksichtigungswürdigen Gründen, Darlehen für Maßnahmen zur Schaffung von
  Barrierefreiheit sowie mögliche Zuschüsse oder Sonderförderaktionen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Nicht zitiert: § 4 Abs 1 Z 2 bis 4 und 7 bis 9 (Barrierefreiheit, Energiestandards, Ausnahmen der Landesregierung,
Mängel gemeinnütziger Bauvereinigungen, Erfüllungsgarantie der Bauträger). Sie stehen unter „Nicht modelliert“.

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur "Wohnbauförderungsgesetz"` bei `Lvwg` und `Vwgh`, `"Wohnbauförderung"` bei
`Vwgh`, `Lvwg` und `Justiz`: keine Treffer. Es gibt deshalb keinen Rechtsprechungssatz in dieser Datei.

## Befunde

* **Eigenmittel: die Grenze ist exakt zehn Prozent** (`eigenmittel_grenze`): „Zumindest 10%“ heißt `10 · eigenmittel ≥
  gesamtbaukosten`, in ganzen Cent ohne Rundung. Bei 1 000 000 Cent Gesamtbaukosten reichen 100 000 Cent, 99 999 nicht.
* **Mehr Eigenmittel ist nie schlechter** (`eigenmittel_monoton`): Wer die Grenze erfüllt, erfüllt sie auch mit einem
  Cent mehr. Der Satz ist eine Eigenschaft der Ungleichung, nicht des Gesetzes.
* **Zwei laufende Darlehen pro Wohneinheit** (`darlehen_grenze`): Lesart: Das neue Darlehen wird zu den bestehenden
  gezählt. Mit einem bestehenden Darlehen ist das zweite zulässig. Mit zwei bestehenden ist das dritte nur zulässig, wenn
  die Ausnahme für Barrierefreiheit (Tatsache) oder berücksichtigungswürdige Gründe (Wertung) greift. Die Gegenlesart
  zählte nur die Darlehen vor der Förderung; das Modell folgt der hier genannten Lesart.
* **Eine Ausnahme ohne Entscheidung bleibt offen** (`darlehen_offen_bei_offen`): Sind die berücksichtigungswürdigen Gründe
  nicht entschieden und liegt keine Barrierefreiheit vor, bleibt ein drittes Darlehen (oder mehr) `offen`, nie `ja`.
* **Feststehende Mängel gehen vor** (`fehlende_finanzierung_nein`): Ist die Finanzierung nicht gesichert, ist das Ergebnis
  `nein`, unabhängig von Eigenmitteln, Darlehen und der offenen Ausnahme (feststehend schlägt offen).

## Nicht modelliert

* Ob die Finanzierung „gesichert“ ist (Z 1, prognostische Beurteilung): Das Modell nimmt sie als Tatsache `Bool` entgegen
  (`Bauvorhaben.finanzierungGesichert`), der Aufrufer entscheidet.
* Die Gesamtbaukosten selbst: Das Modell nimmt sie als Zahl in Cent entgegen. Ob ein Posten zu den Gesamtbaukosten
  gehört, entscheidet der Aufrufer (Begriff nicht geprüft).
* Die Ausnahmen der Landesregierung nach § 4 Abs 1 Z 7 (begründete Sonderfälle bei natürlichen Personen, „um sonstige
  Fördervoraussetzungen“): Sie können auch einen Ausschluss nach Z 1, 5 oder 6 aufheben; `nein` im Modell steht unter diesem
  Vorbehalt.
* Die Barrierefreiheit (Z 2), die Qualitätsstandards und Mindeststandards (Z 3 und 4), die Mängel gemeinnütziger
  Bauvereinigungen (Z 8), die Erfüllungsgarantie der Bauträger (Z 9) und die Zuschüsse und Sonderförderaktionen, die Z 6 ausnimmt.
* Die Richtlinien nach § 16, in denen die Förderkriterien weiter festgelegt sind.
* Die Förderungshöhe und die Darlehenskonditionen. Kündigung, Fälligstellung, Tilgungsnachlass und Zinsenzuschüsse
  (§§ 6, 17, 19, 24 Abs 4): `BgldWFG.Rueckforderung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1 Z 1, 5, 6 Bgld. WFG 2018 | `eigenmittel_grenze`, `darlehen_grenze`

namespace AustrianLawLean.BgldWFG.Grundsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 4 Abs 1 Z 5: Eigenmittel von zumindest zehn Prozent der Gesamtbaukosten. Beträge in ganzen Cent. Der Vergleich
    ist exakt: `10 · eigenmittel ≥ gesamtbaukosten`, ohne Rundung. -/
def eigenmittelAusreichend (gesamtbaukostenCent eigenmittelCent : Nat) : Bool :=
  decide (gesamtbaukostenCent ≤ 10 * eigenmittelCent)

/-- § 4 Abs 1 Z 6: Höchstens zwei laufende Förderungsdarlehen pro Wohneinheit. Lesart: `bestehend` zählt die bisherigen
    Darlehen ohne das neue; das neue wird mitgezählt. Ausnahmen: Barrierefreiheit (Tatsache) und berücksichtigungswürdige
    Gründe (`ausnahme`, eine Wertung). -/
def darlehenZulaessig (bestehend : Nat) (barrierefrei : Bool) (ausnahme : Wertung) : Wertung :=
  if bestehend + 1 ≤ 2 then .ja
  else if barrierefrei then .ja
  else ausnahme

/-- Ein Bauvorhaben mit den Tatsachen, die § 4 Abs 1 Z 1, 5 und 6 brauchen. Alle Felder sind Pflicht, ohne Voreinstellung.
    Die berücksichtigungswürdigen Gründe sind keine Tatsache, sondern eine Wertung (siehe `ergebnis`). -/
structure Bauvorhaben where
  /-- § 4 Abs 1 Z 1: die Finanzierung des Bauvorhabens ist gesichert. -/
  finanzierungGesichert : Bool
  /-- Gesamtbaukosten in Cent (Rechengröße, siehe Nicht modelliert). -/
  gesamtbaukostenCent : Nat
  /-- Eigenmittel in Cent (§ 4 Abs 1 Z 5). -/
  eigenmittelCent : Nat
  /-- Bestehende laufende Förderungsdarlehen pro Wohneinheit, ohne das neue (§ 4 Abs 1 Z 6, Lesart). -/
  bestehendeDarlehen : Nat
  /-- Maßnahme zur Schaffung von Barrierefreiheit (§ 4 Abs 1 Z 6 Ausnahme). -/
  barrierefrei : Bool
  deriving Repr

/-- Ergebnis der Grundsätze nach § 4 Abs 1 Z 1, 5 und 6. Feststehende Ausschlüsse (Finanzierung, Eigenmittel) ergeben
    `nein`, bevor die offene Ausnahme wirkt. Sonst entscheidet das Darlehen nach `darlehenZulaessig`. `ja` heißt nur, dass
    diese drei Grundsätze der Förderung nicht entgegenstehen. `nein` gilt vorbehaltlich einer Ausnahme, die die
    Landesregierung für natürliche Personen in begründeten Sonderfällen nach Z 7 bewilligen kann (nicht modelliert). -/
def ergebnis (b : Bauvorhaben) (ausnahme : Wertung) : Wertung :=
  if b.finanzierungGesichert = false then .nein
  else if eigenmittelAusreichend b.gesamtbaukostenCent b.eigenmittelCent = false then .nein
  else darlehenZulaessig b.bestehendeDarlehen b.barrierefrei ausnahme

/-! ## Beispiele (beide Seiten jeder Grenze) -/

/-- Ein Bauvorhaben, das alle Grundsätze erfüllt: 1 000 000 Cent Gesamtbaukosten, 100 000 Cent Eigenmittel (genau zehn
    Prozent), kein bestehendes Darlehen. -/
def beispielGrenzeErreicht : Bauvorhaben :=
  { finanzierungGesichert := true, gesamtbaukostenCent := 1000000, eigenmittelCent := 100000,
    bestehendeDarlehen := 0, barrierefrei := false }

/-- Wie `beispielGrenzeErreicht`, aber mit einem Cent weniger Eigenmittel: die Grenze wird unterschritten. -/
def beispielGrenzeUnterschritten : Bauvorhaben :=
  { beispielGrenzeErreicht with eigenmittelCent := 99999 }

/-- Ein drittes Darlehen auf einer Wohneinheit mit zwei bestehenden Darlehen. -/
def beispielDrittesDarlehen : Bauvorhaben :=
  { beispielGrenzeErreicht with bestehendeDarlehen := 2 }

/-- Wie `beispielDrittesDarlehen`, aber mit Barrierefreiheit: die Ausnahme greift. -/
def beispielDrittesDarlehenBarrierefrei : Bauvorhaben :=
  { beispielDrittesDarlehen with barrierefrei := true }

/-! ## Sätze -/

/-- Eigenmittel: 100 000 Cent reichen bei 1 000 000 Cent Gesamtbaukosten, 99 999 nicht. -/
theorem eigenmittel_grenze :
    eigenmittelAusreichend 1000000 100000 = true ∧ eigenmittelAusreichend 1000000 99999 = false := by
  decide

/-- Eigenmittel sind monoton: wer die Grenze erfüllt, erfüllt sie mit einem Cent mehr. Beispiel:
    `eigenmittelAusreichend 1000000 100000 = true` und `eigenmittelAusreichend 1000000 100001 = true`. -/
theorem eigenmittel_monoton (g e : Nat) (h : eigenmittelAusreichend g e = true) :
    eigenmittelAusreichend g (e + 1) = true := by
  simp only [eigenmittelAusreichend, decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel zu `eigenmittel_monoton`: die Grenze gilt auch mit einem Cent mehr. -/
example : eigenmittelAusreichend 1000000 100001 = true := by
  decide

/-- Lesart Z 6: Das zweite Darlehen ist zulässig, das dritte nur mit Ausnahme. -/
theorem darlehen_grenze :
    darlehenZulaessig 1 false .nein = .ja ∧ darlehenZulaessig 2 false .nein = .nein ∧
      darlehenZulaessig 2 false .ja = .ja := by
  decide

/-- Eine offene Ausnahme bei einem dritten oder weiteren Darlehen (ohne Barrierefreiheit) bleibt offen, nie `ja`. -/
theorem darlehen_offen_bei_offen (n : Nat) (h : 2 ≤ n) : darlehenZulaessig n false .offen = .offen := by
  unfold darlehenZulaessig
  have hn : ¬ (n + 1 ≤ 2) := by omega
  simp [hn]

/-- Feststehend schlägt offen: ohne gesicherte Finanzierung ist das Ergebnis `nein`, egal welche Ausnahme offen ist. -/
theorem fehlende_finanzierung_nein (b : Bauvorhaben) (ausnahme : Wertung) (h : b.finanzierungGesichert = false) :
    ergebnis b ausnahme = .nein := by
  unfold ergebnis
  simp [h]

/-- Nicht-Leerheit der Ausgänge: `ja`, `nein` und `offen` kommen vor. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ergebnis beispielGrenzeErreicht .nein = .ja ∧ ergebnis beispielGrenzeUnterschritten .nein = .nein ∧
      ergebnis beispielDrittesDarlehen .offen = .offen ∧
      ergebnis beispielDrittesDarlehenBarrierefrei .nein = .ja := by
  decide

end AustrianLawLean.BgldWFG.Grundsaetze
