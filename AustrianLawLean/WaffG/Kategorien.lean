/-!
# Kategorien der Schusswaffen (§§ 17 bis 19, 30 WaffG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WaffG 1996 (Gesetzesnummer 10006016):
§ 17 (`NOR40271905`), § 18 (`NOR40271906`), § 19 (`NOR40119230`), § 30 (`NOR40211251`). Eine schon
kundgemachte künftige Fassung gibt es nach RIS-Abfrage (`--datum 2028-01-01`) nicht.

Zitate:
* **§ 17 Abs 1 WaffG** (Auszug): „Verboten sind der Erwerb, die Einfuhr, der Besitz, das Überlassen und
  das Führen […] 5. von Schusswaffen, die mit einer Vorrichtung zur Dämpfung des Schussknalles versehen
  sind; das Verbot erstreckt sich auch auf die erwähnte Vorrichtung allein; […] 7. von halbautomatischen
  Faustfeuerwaffen mit Zentralfeuerzündung und eingebautem oder eingesetztem Magazin, das mehr als 20
  Patronen aufnehmen kann; 8. von halbautomatischen Schusswaffen mit Zentralfeuerzündung, soweit sie
  nicht unter Z 7 fallen, mit eingebautem oder eingesetztem Magazin, das mehr als zehn Patronen
  aufnehmen kann; […]“ (Z 1 bis 4, 6 und 11: Tarnwaffen, Klapp- und Kurzwaffen, Pumpguns,
  Schlagringe und Ähnliches, kurzbare halbautomatische Waffen.)
* **§ 17 Abs 3 Satz 1 und 2 WaffG:** „Die Behörde kann verlässlichen Menschen, die das 25. Lebensjahr
  vollendet haben und überwiegendes berechtigtes Interesse an Erwerb, Einfuhr, Besitz oder Führen
  nachweisen, Ausnahmen von Verboten der Abs. 1 und 2 bewilligen, soweit keine Tatsachen die Annahme
  rechtfertigen, dass sie einen verfassungsgefährdenden Angriff gemäß § 6 Abs. 3 des Staatsschutz- und
  Nachrichtendienst-Gesetzes (SNG), BGBl. I Nr. 5/2016, begehen werden. Die Ausübung des Schießsports
  stellt kein überwiegendes berechtigtes Interesse für Schusswaffen gemäß Abs. 1 Z 2 bis 4 dar.“
* **§ 18 Abs 1 und 2 Satz 1 WaffG:** „Der Erwerb, der Besitz und das Führen von Kriegsmaterial sind
  verboten. […] Der Bundesminister für Landesverteidigung kann verlässlichen Menschen, die das 25.
  Lebensjahr vollendet haben und ein berechtigtes Interesse für den Erwerb, Besitz oder das Führen von
  Kriegsmaterial glaubhaft machen, Ausnahmen von den Verboten des Abs. 1 bewilligen.“
* **§ 19 Abs 1 WaffG:** „Schusswaffen der Kategorie B sind Faustfeuerwaffen, Repetierflinten und
  halbautomatische Schußwaffen, die nicht Kriegsmaterial oder verbotene Waffen sind.“
* **§ 30 WaffG:** „Schusswaffen der Kategorie C sind alle Schusswaffen, die nicht der Kategorie A oder B
  angehören, sowie alle Schusswaffen, die nach dem 8. April 2016 gemäß der Durchführungsverordnung (EU)
  2015/2403 zur Festlegung gemeinsamer Leitlinien über Deaktivierungsstandards und -techniken, die
  gewährleisten, dass Feuerwaffen bei der Deaktivierung endgültig unbrauchbar gemacht werden, ABl. Nr.
  L 333 vom 19.12.2015 S. 62, deaktiviert worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "WaffG §17" --gericht Vwgh` (die ersten zehn Treffer gesichtet). Für die
Kategorienbildung selbst enthält der Wortlaut alles, was das Modell braucht; die Treffer betreffen
Einzelfragen der Ausnahmebewilligung und werden nicht übernommen.

## Befunde

* **Kriegsmaterial und deaktivierte Waffen (`kriegsmaterial_ist_a`, `deaktiviert_ist_c`):** Eine nicht
  deaktivierte Schusswaffe, die Kriegsmaterial ist, gehört stets zu Kategorie A. Jede nach dem
  8. April 2016 deaktivierte Schusswaffe gehört zu Kategorie C (§ 30 am Ende), auch wenn sie vorher
  Kategorie A oder B war.
* **Mehr Magazinplätze nie milder (`groesseres_magazin_bleibt_a`):** Wer eine Waffe schon wegen ihrer
  Magazingröße in Kategorie A einordnen muss, ordnet sie mit einem größeren Magazin nicht in B oder C
  ein (ohne Deaktivierung).
* **Grenzen 20 und 10 Patronen:** Eine halbautomatische Faustfeuerwaffe mit 20 Patronen ist Kategorie
  B, mit 21 Kategorie A; eine halbautomatische Langwaffe mit Zentralfeuerzündung mit 10 Patronen ist
  Kategorie B, mit 11 Kategorie A (`pistole_grenze`, `langwaffe_grenze`).
* **Schießsport ist kein Ausnahmegrund für Tarnwaffen, Klapp- und Kurzwaffen, Flinten mit Kurzlauf
  und Pumpguns (`schiesssport_reicht_nicht`):** § 17 Abs 3 Satz 2 mit Abs 1 Z 2 bis 4.

**Annahmen:** (1) Die Vorbehaltsklausel „soweit sie nicht unter Z 7 fallen“ in Z 8 ist so zu lesen, dass
Z 8 die halbautomatischen Schusswaffen ohne die Faustfeuerwaffen erfasst (Faustfeuerwaffen werden nur
von Z 7 mit der Grenze 20 erfasst). Das folgt nicht aus dem Wortlaut allein (er ließe auch zu, dass Z 8 jede
halbautomatische Faustfeuerwaffe mit mehr als zehn Patronen erfasst, die nicht schon unter Z 7 fällt),
wohl aber aus den Materialien und der Richtlinie: ErläutRV 379 BlgNR XXVI. GP
(https://www.parlament.gv.at/dokument/XXVI/I/379/imfname_722366.pdf, Allgemeiner Teil, 1. Hauptgesichtspunkte):
„halbautomatische Schusswaffen mit hoher Magazinkapazität (für halbautomatische Faustfeuerwaffen ab 20
Patronen, für sonstige halbautomatische Schusswaffen ab zehn Patronen)“; zu § 17 Abs 1 (S 6 f): „Dies
bedeutet beispielsweise, dass der Besitzer einer Glock 17 mit einem Magazin für 17 Patronen keiner Bewilligung
gemäß Z 8 bedarf, wenn dieses Magazin (zufällig auch) zu seinem halbautomatischen Gewehr mit
Zentralfeuerzündung passt“ (ein Magazinfall: es geht um das Magazin zum Gewehr; dass die Pistole selbst
nicht unter Z 8 fällt, setzt die Stelle nur voraus), und „Der gemeinsame Besitz eines halbautomatischen Gewehres mit Zentralfeuerzündung und
eines Magazins für Faustfeuerwaffen mit Zentralfeuerzündung, das bis zu 20 Patronen aufnehmen kann, soll
weiterhin zulässig sein.“ (Die Materialien binden kein Gericht; „ab 20“ im Allgemeinen Teil ist ungenau,
der Gesetzestext sagt „mehr als 20“.) Dazu Anhang I Teil II Kategorie A Nr. 7 der Richtlinie 91/477/EWG
idF der Richtlinie (EU) 2017/853 (EUR-Lex, CELEX 32017L0853, Art. 1 Nr. 19, Anhang I Abschnitt II Unterabschnitt A): a) „Kurz-Feuerwaffen“ mit
Ladevorrichtung „mit einer Kapazität von mehr als 20 Patronen“, b) „Lang-Feuerwaffen“ mit Ladevorrichtung „mit
einer Kapazität von mehr als zehn Patronen“. Eine Entscheidung eines Gerichts zum Verhältnis von Z 7 und Z 8
wurde nicht gefunden (VwGH-Abfrage ohne einschlägigen Rechtssatz). (2) Ob die übrigen Verbotsmerkmale vorliegen (Z 1 bis 6, 11 und
Verordnung nach Abs 2), ist ein Parameter (`sonstigeVerbotsmerkmale`).

## Nicht modelliert

* Die Merkmale der Z 1 bis 4, 6 und 11 im Einzelnen, die Verordnung nach Abs 2 (neuartige Waffen,
  Expansivgeschosse), die Verfallsregel nach Abs 4, die Ausnahmen für Arbeitgeber (Abs 3a),
  Jagdkarteninhaber (Abs 3b) und Sportschützen (Abs 3c), die Ausnahme des § 19 Abs 2
  (Verordnung für bestimmte Jagdwaffen).
* Kriegsmaterial: Staatsoberhäupter (§ 18 Abs 3a), Überlassung (Abs 3b, 3c), Patronen (Abs 4),
  Befristung und Widerruf (Abs 3), das Einvernehmen mit dem Bundesminister für Inneres und die
  Versagungsgründe (§ 18 Abs 2 Satz 2 und 3) außer als Parameter.
* Munition, Magazine als Gegenstand für sich und Waffen, die keine Schusswaffen sind (Kategorie D
  gibt es nicht mehr; Hieb- und Stichwaffen siehe § 17 Abs 1 Z 6 nur im Text).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WaffG.Kategorien

/-- Kategorie einer Schusswaffe nach §§ 17 bis 19, 30 WaffG. -/
inductive Kategorie where
  /-- Kategorie A: verbotene Waffen (§ 17) und Kriegsmaterial (§ 18). -/
  | a
  /-- Kategorie B: Faustfeuerwaffen, Repetierflinten, halbautomatische Schusswaffen (§ 19 Abs 1). -/
  | b
  /-- Kategorie C: alle übrigen und deaktivierte Schusswaffen (§ 30). -/
  | c
  deriving DecidableEq, Repr

/-- Die für die Einordnung maßgeblichen Merkmale einer Schusswaffe. -/
structure Schusswaffe where
  /-- Die Waffe ist Kriegsmaterial (§ 18 Abs 1). -/
  kriegsmaterial : Bool := false
  /-- Die Waffe wurde nach dem 8. April 2016 nach der Durchführungsverordnung (EU) 2015/2403
      deaktiviert (§ 30). -/
  deaktiviert : Bool := false
  /-- Faustfeuerwaffe (§ 17 Abs 1 Z 7, § 19 Abs 1). -/
  faustfeuerwaffe : Bool := false
  /-- Repetierflinte (§ 19 Abs 1). -/
  repetierflinte : Bool := false
  /-- Halbautomatische Schusswaffe (§ 17 Abs 1 Z 7, 8, § 19 Abs 1). -/
  halbautomatisch : Bool := false
  /-- Zentralfeuerzündung (§ 17 Abs 1 Z 7, 8). -/
  zentralfeuer : Bool := false
  /-- Zahl der Patronen, die das eingebaute oder eingesetzte Magazin aufnehmen kann. -/
  magazin : Nat := 0
  /-- Eines der übrigen Verbotsmerkmale des § 17 Abs 1 (Z 1 bis 6, 11) oder der Verordnung nach
      Abs 2 liegt vor. -/
  sonstigeVerbotsmerkmale : Bool := false
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Z 7 und 8: halbautomatische Schusswaffe mit Zentralfeuerzündung und zu großem
    Magazin. Faustfeuerwaffen: mehr als 20 Patronen (Z 7); andere halbautomatische Schusswaffen:
    mehr als zehn Patronen (Z 8, nach Annahme 1 im Dateikopf). -/
def magazinVerbot (w : Schusswaffe) : Bool :=
  w.halbautomatisch && w.zentralfeuer &&
    (if w.faustfeuerwaffe then 20 < w.magazin else 10 < w.magazin)

/-- § 17 Abs 1: verbotene Waffe (ohne Kriegsmaterial, das § 18 regelt). -/
def verboten (w : Schusswaffe) : Bool :=
  w.sonstigeVerbotsmerkmale || magazinVerbot w

/-- Kategorie der Schusswaffe. Reihenfolge: § 30 am Ende (deaktiviert: C), § 18 Abs 1
    (Kriegsmaterial: A), § 17 Abs 1 (verbotene Waffe: A), § 19 Abs 1 (Faustfeuerwaffe,
    Repetierflinte, halbautomatisch: B), sonst § 30 Satz 1 (C). -/
def kategorie (w : Schusswaffe) : Kategorie :=
  if w.deaktiviert then .c
  else if w.kriegsmaterial then .a
  else if verboten w then .a
  else if w.faustfeuerwaffe || w.repetierflinte || w.halbautomatisch then .b
  else .c

/-- § 18 Abs 1: nicht deaktiviertes Kriegsmaterial ist Kategorie A. -/
theorem kriegsmaterial_ist_a (w : Schusswaffe) (h : w.kriegsmaterial = true)
    (hd : w.deaktiviert = false) : kategorie w = .a := by
  simp [kategorie, h, hd]

/-- § 30 am Ende: eine deaktivierte Schusswaffe ist Kategorie C. -/
theorem deaktiviert_ist_c (w : Schusswaffe) (h : w.deaktiviert = true) : kategorie w = .c := by
  simp [kategorie, h]

/-- Eine Waffe ohne Kriegsmaterial und ohne Deaktivierung, die verboten ist, ist Kategorie A. -/
theorem verboten_ist_a (w : Schusswaffe) (hd : w.deaktiviert = false)
    (hk : w.kriegsmaterial = false) (h : verboten w = true) : kategorie w = .a := by
  simp [kategorie, hd, hk, h]

/-- Ein größeres Magazin macht eine Waffe, die schon wegen ihres Magazins Kategorie A ist, nicht
    milder (ohne Deaktivierung). -/
theorem groesseres_magazin_bleibt_a (w : Schusswaffe) (m : Nat) (hd : w.deaktiviert = false)
    (hk : w.kriegsmaterial = false) (ha : magazinVerbot w = true) (hm : w.magazin ≤ m) :
    kategorie { w with magazin := m } = .a := by
  have h2 : magazinVerbot { w with magazin := m } = true := by
    unfold magazinVerbot at ha ⊢
    cases hh : w.halbautomatisch <;> cases hz : w.zentralfeuer <;> cases hf : w.faustfeuerwaffe <;>
      simp_all <;> omega
  have hv : verboten { w with magazin := m } = true := by
    unfold verboten; simp [h2]
  exact verboten_ist_a _ hd hk hv

/-! ### Beispiele für alle Ausgänge -/

/-- Halbautomatische Pistole, Zentralfeuer, 20 Patronen: Kategorie B; mit 21 Patronen: Kategorie A. -/
theorem pistole_grenze :
    kategorie { faustfeuerwaffe := true, halbautomatisch := true, zentralfeuer := true,
                magazin := 20 } = .b ∧
    kategorie { faustfeuerwaffe := true, halbautomatisch := true, zentralfeuer := true,
                magazin := 21 } = .a := by
  decide

/-- Halbautomatisches Gewehr, Zentralfeuer, 10 Patronen: Kategorie B; mit 11 Patronen: Kategorie A. -/
theorem langwaffe_grenze :
    kategorie { halbautomatisch := true, zentralfeuer := true, magazin := 10 } = .b ∧
    kategorie { halbautomatisch := true, zentralfeuer := true, magazin := 11 } = .a := by
  decide

/-- Einzellader oder Repetierbüchse (weder Faustfeuer noch Repetierflinte noch halbautomatisch):
    Kategorie C; Repetierflinte: Kategorie B; deaktivierte Pistole: Kategorie C; Kriegsmaterial:
    Kategorie A; Schalldämpfer-Waffe (sonstiges Verbotsmerkmal): Kategorie A. -/
theorem alle_kategorien :
    kategorie {} = .c ∧
    kategorie { repetierflinte := true } = .b ∧
    kategorie { faustfeuerwaffe := true, deaktiviert := true } = .c ∧
    kategorie { kriegsmaterial := true } = .a ∧
    kategorie { repetierflinte := true, sonstigeVerbotsmerkmale := true } = .a := by
  decide

/-! ### Ausnahmebewilligung für Kategorie A und Kriegsmaterial (§ 17 Abs 3, § 18 Abs 2) -/

/-- Antrag auf Ausnahme von einem Verbot des § 17 Abs 1 oder 2. -/
structure AntragA where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- Verlässlich (siehe `WaffG.Verlaesslichkeit`). -/
  verlaesslich : Bool
  /-- Ein überwiegendes berechtigtes Interesse wurde nachgewiesen. -/
  interesse : Bool
  /-- Tatsachen rechtfertigen die Annahme eines verfassungsgefährdenden Angriffs (§ 6 Abs 3 SNG). -/
  verfassungsgefaehrdung : Bool := false
  /-- Das geltend gemachte Interesse ist nur die Ausübung des Schießsports. -/
  nurSchiesssport : Bool := false
  /-- Die Waffe fällt unter § 17 Abs 1 Z 2 bis 4. -/
  z2bis4 : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Ausnahmebewilligung: Die Bewilligung steht im Ermessen der Behörde
    („kann“); sie ist nie ein Anspruch. -/
inductive Ausnahme where
  /-- Die gesetzlichen Voraussetzungen sind erfüllt; die Behörde kann bewilligen (Ermessen). -/
  | imErmessen
  /-- Eine Voraussetzung fehlt; eine Bewilligung ist ausgeschlossen. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 17 Abs 3 Satz 1 und 2: verlässlich, mindestens 25 Jahre, überwiegendes berechtigtes Interesse
    (Schießsport allein genügt für Z 2 bis 4 nicht), keine Tatsachen für einen verfassungsgefährdenden
    Angriff. Die Bewilligung steht im Ermessen. -/
def ausnahmeA (a : AntragA) : Ausnahme :=
  if a.verlaesslich && 25 ≤ a.alter && a.interesse && !(a.nurSchiesssport && a.z2bis4) &&
      !a.verfassungsgefaehrdung
  then .imErmessen else .ausgeschlossen

/-- Antrag auf Ausnahme für Kriegsmaterial (§ 18 Abs 2 Satz 1 und 2). -/
structure AntragKM where
  alter : Nat
  verlaesslich : Bool
  /-- Berechtigtes Interesse glaubhaft gemacht. -/
  interesse : Bool
  /-- Gewichtige Interessen, insbesondere militärischer oder sicherheitspolizeilicher Art, sprechen
      gegen die Erteilung (§ 18 Abs 2 Satz 3: dann zu versagen). -/
  gewichtigeGegeninteressen : Bool := false
  deriving DecidableEq, Repr

/-- § 18 Abs 2: Bundesminister für Landesverteidigung, verlässlich, mindestens 25 Jahre, berechtigtes
    Interesse, kein Gegeninteresse (Satz 3). Das Einvernehmen mit dem Bundesminister für Inneres ist
    nicht modelliert. -/
def ausnahmeKM (a : AntragKM) : Ausnahme :=
  if a.verlaesslich && 25 ≤ a.alter && a.interesse && !a.gewichtigeGegeninteressen
  then .imErmessen else .ausgeschlossen

/-- Schießsport allein genügt für Tarn-, Klapp-, Kurzwaffen und Pumpguns nie, in jeder
    Ausprägung der übrigen Merkmale (§ 17 Abs 3 Satz 2 mit Abs 1 Z 2 bis 4). -/
theorem schiesssport_reicht_nicht (a : AntragA) (h1 : a.nurSchiesssport = true)
    (h2 : a.z2bis4 = true) : ausnahmeA a = .ausgeschlossen := by
  simp [ausnahmeA, h1, h2]

/-- Nicht-Leerheit: ein Antrag, der alle Voraussetzungen erfüllt, kommt in das Ermessen; unter 25
    Jahren oder mit nur Schießsport für Pumpguns nicht; Kriegsmaterial ebenso. -/
theorem ausnahme_beispiele :
    ausnahmeA { alter := 30, verlaesslich := true, interesse := true } = .imErmessen ∧
    ausnahmeA { alter := 24, verlaesslich := true, interesse := true } = .ausgeschlossen ∧
    ausnahmeA { alter := 30, verlaesslich := true, interesse := true, nurSchiesssport := true,
                z2bis4 := true } = .ausgeschlossen ∧
    ausnahmeKM { alter := 40, verlaesslich := true, interesse := true } = .imErmessen ∧
    ausnahmeKM { alter := 40, verlaesslich := true, interesse := true,
                 gewichtigeGegeninteressen := true } = .ausgeschlossen := by
  decide

end AustrianLawLean.WaffG.Kategorien
