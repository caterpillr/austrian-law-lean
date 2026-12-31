import AustrianLawLean.BSVG.Pflicht

/-!
# BSVG: Unfallversicherung, Teilversicherungen und Ausnahmen (§§ 3 bis 5)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 3 (`NOR40217516`), § 4
(`NOR40211464`), § 4a (`NOR40182390`), § 5 (`NOR40211465`). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 3 Abs 2 Satz 1 BSVG:** „dessen zuletzt im Sinne des § 25 des Bewertungsgesetzes festgestellter Einheitswert den Betrag von
  150 € erreicht oder übersteigt oder für den ein Einheitswert aus anderen als den Gründen des § 25 Z 1 des Bewertungsgesetzes
  nicht festgestellt wird.“
* **§ 5 Abs 1 Z 1 BSVG:** „lediglich in der Ausübung der sich aus einer Jagd- oder Fischereipachtung ergebenden Berechtigung
  besteht, sofern sie nicht aus dem Ertrag dieser Tätigkeit überwiegend ihren Lebensunterhalt bestreiten“.
* **§ 5 Abs 2 BSVG:** „die das 15. Lebensjahr noch nicht vollendet haben, ausgenommen, sofern diese mit einem der
  Pflichtversicherung gemäß § 2 Abs. 1 Z 1 unterliegenden Elternteil ein und denselben land(forst)wirtschaftlichen Betrieb
  auf gemeinsame Rechnung und Gefahr führen.“

Ergänzend gelesen (nicht gehasht): §§ 262 Abs 3, 263 Abs 4, 279 Abs 4, 338 und 353 Abs 2 BSVG. Wer am 31. Dezember 1998
bzw. 1999 nach dem früheren § 5 Abs 2 von der Krankenversicherung ausgenommen war, bleibt es, solange der maßgebliche
Sachverhalt unverändert ist (Eingabe `altAusnahme`). In der Unfallversicherung halten §§ 279 Abs 4 und 338 frühere Stände
(Eingabe `altfall`, Ergebnis offen).

## Rechtsprechung

VwGH-Rechtssätze abgefragt für „BSVG §3“ (95 Treffer, die ersten zehn gelesen), „BSVG §5“ (26 Treffer, die ersten zehn
gesehen); OGH-Rechtssätze nach Norm.
* VwGH 15. 10. 2024, Ro 2021/08/0019 (ECLI:AT:VWGH:2024:RO2021080019.J01): Unterbleibt die Feststellung wegen Geringfügigkeit
  (auch Imkerei unter 50 Völkern), sei das kein Fall „aus anderen als den Gründen des § 25 Z 1“. Im Erkenntnis selbst
  (ECLI:AT:VWGH:2024:RO2021080019.J00): ab dem Zeitpunkt, ab dem er überwiegend davon lebe, wäre der Imker auch unter 150 Euro
  versichert gewesen.
* VwGH 19. 11. 2024, Ra 2023/08/0141 (ECLI:AT:VWGH:2024:RA2023080141.L07): Deckt die Waldvermutung nicht den ganzen Betrieb, zähle
  für § 3 Abs 2 der anteilige Ertragswert der Waldfläche.
* OGH 8. 6. 1995 (RS0085780, 10ObS5/95): betrifft den Versicherungsschutz bei Unfällen mitarbeitender Kinder, nicht die
  Pflichtversicherung (nicht gerechnet).
* OGH 1990 (RS0084067, 10ObS235/90): desgleichen, für Nebenverrichtungen (nicht gerechnet).
* OGH 15. 9. 1992, 10ObS124/92 (RS0084123): »Der Begriff des Betriebs, der in der landwirtschaftlichen Unfallversicherung
  geschützt werden soll, ist nach unten hin mit dem Einheitswert von zweitausend Schilling (§ 25 Z 1 Bewertungsgesetz)
  abzugrenzen.« Nicht angewendet: § 3 Abs 2 Satz 2 versichert heute auch darunter, wenn die Person davon lebt.

## Spannungen

### Zwergbetriebe unter der Grenze
**Art:** Höchstgericht.
**Wortlaut:** § 3 Abs 2 Satz 2: Pflichtversicherung bei Einheitswert unter 150 € für Personen, die überwiegend davon leben.
**Rechtsprechung:** RS0084123 (1992, zur früheren Grenze in Schilling): kein land(forst)wirtschaftlicher Betrieb.
**Modell:** Wortlaut; `uvGrenze` versichert bei überwiegendem Lebensunterhalt.

**Lesarten.** § 5 gilt nur für Kranken- und Pensionsversicherung; die Unfallversicherung kennt keine Ausnahme dort.
`ausgenommenNachP5` gibt für die Unfallversicherung `nein` aus.

**Abweichungen vom GSVG.** § 4 kennt keinen Antrag auf Krankenversicherung, § 4a keine Teilversicherung für Wochengeld (GSVG § 3
Abs 3 Z 3a): Das Ergebnis ist für Wochengeld offen. Kein Kleinunternehmer wie in § 4 GSVG.

## Befunde

* **Unfallversicherung ab 150 Euro (`uv_grenzen`):** Ein Einheitswert von 150 Euro reicht, 149 Euro nur, wenn man davon lebt.
* **Jagdpacht (`jagdpacht`):** Wer nur eine Jagd gepachtet hat und davon nicht überwiegend lebt, ist von Kranken- und
  Pensionsversicherung ausgenommen.
* **Kinder unter 15 (`kinder_unter_15`):** Führen sie den Betrieb mit einem versicherten Elternteil gemeinsam auf Rechnung und
  Gefahr, sind sie trotzdem von der Krankenversicherung ausgenommen.

## Annahmen

(1) Geldbeträge in Euro, der Einheitswert für § 3 Abs 2 lit a bis d in Drittel-Euro (keine Rundung, die der Text nicht nennt).
(2) Stand am 31. Dezember 2026.

## Mutationstest

`tools/mutiere.py`: Die zwei Überlebenden sind vertauschte Argumente von `Wertung.und` (gleichwertig).

## Nicht modelliert

@nicht-modelliert p3/abs1/satz1: Einleitung der Aufzählung, die Personenkreise rechnen `uvGruppeZ1` und `uvAngehoeriger`
@nicht-modelliert p3/abs2/satz3: Einleitung zur Ermittlung des Einheitswertes, lit a bis d rechnet `uvEwDrittel`
@nicht-modelliert p4/t1/satz1: Einleitung der Aufzählung, die Fälle rechnet `kvTeil`
@nicht-modelliert p4a/abs1/satz1: Einleitung der Aufzählung, die Fälle rechnet `pvTeil`
@nicht-modelliert p5/abs1/satz1: Einleitung der Aufzählung und Anmerkung zur aufgehobenen Z 3
@nicht-modelliert p5/abs3/satz2: Anmerkung zur Aufhebung des Abs 4, kein Normtext

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 5 BSVG, VwGH Ro 2021/08/0019 | `uv_grenzen`, `jagdpacht`, `kinder_unter_15`, `uv_ohne_ausnahme`

namespace AustrianLawLean.BSVG.Ausnahmen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 3: Unfallversicherung -/

/-- § 3 Abs 1 Z 1: die Betriebsführer und Gesellschafter nach § 2 Abs 1 Z 1 und 1a.
    @key p3/abs1/z1 -/
def uvGruppeZ1 (betriebsfuehrerZ1 gesellschafterZ1a : Bool) : Bool := betriebsfuehrerZ1 || gesellschafterZ1a

/-- § 3 Abs 1 Z 2: Ehegatte, eingetragener Partner, Kinder, Enkel, Wahl-, Stief- und Schwiegerkinder, Eltern, Großeltern, Wahl-,
    Stief- und Schwiegereltern und Geschwister, die im Betrieb tätig sind und nicht wegen der Beschäftigung im Betrieb nach ASVG
    oder GSVG versichert sind.
    @key p3/abs1/z2 -/
def uvAngehoeriger (genannterVerwandter taetigImBetrieb asvgOderGsvgAusBeschaeftigung : Bool) : Bool :=
  genannterVerwandter && taetigImBetrieb && !asvgOderGsvgAusBeschaeftigung

/-- Stand der Einheitswertfeststellung nach § 25 BewG. -/
inductive EwStand where
  /-- Festgestellt, Betrag in Euro. -/
  | festgestellt (euro : Nat)
  /-- Nicht festgestellt wegen Geringfügigkeit nach § 25 Z 1 BewG. -/
  | nichtGeringfuegig
  /-- Nicht festgestellt aus anderen Gründen. -/
  | nichtAnders
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Satz 1 und 2: Grenze von 150 Euro Einheitswert. `gesellschafterZ1a` ist davon ausgenommen. Unter der Grenze (auch
    bei Nichtfeststellung wegen Geringfügigkeit) entscheidet, ob die Person überwiegend davon lebt. `altfall`: §§ 279 Abs 4 oder
    338 halten den früheren Stand, dann offen.
    @key p3/abs2/satz1, p3/abs2/satz2 -/
def uvGrenze (stand : EwStand) (lebtUeberwiegendDavon : Wertung) (gesellschafterZ1a altfall : Bool) : Wertung :=
  if gesellschafterZ1a then .ja
  else if altfall then .offen
  else match stand with
    | .festgestellt e => if 150 ≤ e then .ja else lebtUeberwiegendDavon
    | .nichtGeringfuegig => lebtUeberwiegendDavon
    | .nichtAnders => .ja

/-- Gesamtergebnis der Unfallversicherung: genannter Personenkreis und Grenze. § 5 nennt nur Kranken- und Pensionsversicherung,
    es gibt kein Mindestalter. -/
def uvPflicht (personenkreis : Bool) (grenze : Wertung) : Wertung := Wertung.und (.ofBool personenkreis) grenze

/-- § 3 Abs 2 lit a bis d: maßgeblicher Einheitswert in Drittel-Euro. `ew` festgestellter Wert, `verpachtet` und `waldflaeche`
    anteilige Ertragswerte, Zupachtung von Familienangehörigen (§ 23 Abs 3 dritter Satz) voll, sonst zu zwei Dritteln, Erwerb
    und Veräußerung ohne neue Feststellung.
    @key p3/abs2/lita, p3/abs2/litb, p3/abs2/litc, p3/abs2/litd -/
def uvEwDrittel (ew verpachtet zupachtFamilie zupachtSonst erworben veraeussert waldflaeche : Nat) : Nat :=
  3 * (ew + zupachtFamilie + erworben + waldflaeche - verpachtet - veraeussert) + 2 * zupachtSonst

/-- Liegt der nach lit a bis d ermittelte Wert bei mindestens 150 Euro? -/
def uvEwReicht (drittel : Nat) : Bool := decide (450 ≤ drittel)

/-- § 3 Abs 2 Schlussteil: Wirksamkeit der Änderungen des Einheitswertes (Flächenänderungen am folgenden Monatsersten, sonstige
    am ersten Tag des Vierteljahres nach Zustellung des Bescheides).
    @key p3/abs2/s1/satz1, p3/abs2/s1/satz2 -/
def uvEwWirksamAb (flaechenaenderung : Bool) (tag : Datum) : Datum := Pflicht.ewWirksamAb flaechenaenderung tag

/-- § 3 Abs 3: Während des Verlassenschaftsverfahrens bleiben die beim Tod versicherten Angehörigen versichert, ebenso wer die
    Voraussetzungen erst dann erfüllt.
    @key p3/abs3 -/
def uvImVerlassverfahren (verfahrenLaeuft beimTodVersichert trittWaehrendEin : Bool) : Bool :=
  verfahrenLaeuft && (beimTodVersichert || trittWaehrendEin)

/-! ## § 4: Teilversicherung in der Krankenversicherung -/

/-- Fälle des § 4. -/
inductive KvFall where
  /-- Z 1: Pension (Übergangspension) oder Übergangsgeld nach § 156; `andersVersichert`: nach § 2 Abs 6, § 4 Abs 1 Z 8 ASVG oder
      § 3 Abs 2 GSVG. -/
  | pension (andersVersichert inlandsaufenthalt : Bool)
  /-- Z 2: Person nach § 2 Abs 1 Z 2 während Präsenz- oder Ausbildungsdienst. -/
  | wehrdienstKind (z2Person asvgTeilversichert ausnahmeBeiAntritt : Bool)
  /-- Z 3: Kinderbetreuungsgeld, SVS zuständig. -/
  | kinderbetreuungsgeld (svsZustaendig : Bool)
  /-- Z 4: Familienzeitbonus, SVS zuständig. -/
  | familienzeitbonus (svsZustaendig : Bool)
  deriving DecidableEq, Repr

/-- § 4: Teilversicherung in der Krankenversicherung.
    @key p4/z1, p4/z2, p4/z3, p4/z4 -/
def kvTeil : KvFall → Bool
  | .pension anders inland => !anders && inland
  | .wehrdienstKind z2 asvg ausnahme => z2 && !asvg && !ausnahme
  | .kinderbetreuungsgeld svs => svs
  | .familienzeitbonus svs => svs

/-! ## § 4a: Teilversicherung in der Pensionsversicherung -/

/-- Wo die Person zuletzt pensionsversichert war. -/
inductive Zuletzt where
  /-- BSVG, nicht ASVG, GSVG oder FSVG. -/
  | bsvg
  | asvgGsvgOderFsvg
  | sonst
  deriving DecidableEq, Repr

/-- Fälle des § 4a Abs 1. -/
inductive PvFall where
  /-- Z 1: Präsenz- oder Ausbildungsdienst (lit a und b). -/
  | wehrdienst
  /-- Z 2: Zivildienst. -/
  | zivildienst
  /-- Z 3: Übergangsgeld nach dem BSVG; `nachAbs6`: nach § 2 Abs 6 versichert. -/
  | uebergangsgeld (nachAbs6 : Bool)
  /-- Z 4: Kindererziehung im Inland; `monat` ab dem Monat nach der Geburt. -/
  | erziehung (monat : Nat) (mehrlinge tatsaechlichUeberwiegend : Bool)
  /-- Z 5: Familienzeitbonus. -/
  | familienzeit
  /-- Wochengeld: in § 4a nicht genannt. -/
  | wochengeld
  deriving DecidableEq, Repr

/-- § 4a Abs 1: Teilversicherung in der Pensionsversicherung. Für Wochengeld schweigt § 4a: offen.
    @key p4a/abs1/z1, p4a/abs1/z2, p4a/abs1/z3, p4a/abs1/z4, p4a/abs1/z5 -/
def pvTeil (zuletzt : Zuletzt) : PvFall → Wertung
  | .wehrdienst => .ofBool (decide (zuletzt = .bsvg))
  | .zivildienst => .ofBool (decide (zuletzt = .bsvg))
  | .uebergangsgeld nachAbs6 => .ofBool (!nachAbs6)
  | .erziehung monat mehrlinge ueberwiegend =>
      .ofBool (decide (zuletzt = .bsvg) && ueberwiegend && decide (1 ≤ monat) &&
        decide (monat ≤ (if mehrlinge then 60 else 48)))
  | .familienzeit => .ofBool (decide (zuletzt = .bsvg))
  | .wochengeld => .offen

/-- § 4a Abs 2: Personen in einem pensionsversicherungsfreien Dienstverhältnis, für die Z 1, 2 und 4 nicht gelten (dieselbe
    Regel wie § 3 Abs 4 GSVG).
    @key p4a/abs2/satz1, p4a/abs2/z1, p4a/abs2/z2 -/
def ausgeschlossenNachAbs2 (pensionsfreiesDienstverhaeltnis : Bool) (geburt aufnahme : Datum) (nach136bBdg : Bool) : Bool :=
  GSVG.Pflicht.ausgeschlossenNachAbs4 pensionsfreiesDienstverhaeltnis geburt aufnahme nach136bBdg

/-- § 4a Abs 1 und 2 zusammen. -/
def pvTeilMitAbs2 (zuletzt : Zuletzt) (f : PvFall) (abs2 : Bool) : Wertung :=
  match f with
  | .wehrdienst | .zivildienst | .erziehung _ _ _ => Wertung.und (.ofBool (!abs2)) (pvTeil zuletzt f)
  | _ => pvTeil zuletzt f

/-! ## § 5: Ausnahmen -/

/-- § 5 Abs 1 Z 1: nur die Ausübung einer Jagd- oder Fischereipacht, ohne überwiegend davon zu leben.
    @key p5/abs1/z1 -/
def jagdFischereipacht (nurPachtberechtigung : Bool) (lebtUeberwiegendDavon : Wertung) : Wertung :=
  Wertung.und (.ofBool nurPachtberechtigung) lebtUeberwiegendDavon.nicht

/-- § 5 Abs 1 Z 2: Angehörige katholischer Orden und Kongregationen und der Anstalten der Evangelischen Diakonie (vgl. Ra
    2021/08/0051: nur Einrichtungen, die umfassend versorgen).
    @key p5/abs1/z2 -/
def ordensangehoerige (katholischerOrden evangelischeDiakonie : Bool) : Bool := katholischerOrden || evangelischeDiakonie

/-- § 5 Abs 2: Kinder, Enkel, Wahl- und Stiefkinder unter 15 sind von der Krankenversicherung ausgenommen, sofern sie mit einem
    nach § 2 Abs 1 Z 1 versicherten Elternteil den Betrieb auf gemeinsame Rechnung und Gefahr führen. `false` heißt: keine
    Ausnahme nach Abs 2 (mitarbeitende Kinder nach § 2 Abs 1 Z 2 versichert Abs 4 erst ab 15).
    @key p5/abs2 -/
def kindUnter15 (kindEnkelWahlStiefkind : Bool) (alter : Nat) (gemeinsamMitVersichertemElternteil : Bool) : Bool :=
  kindEnkelWahlStiefkind && decide (alter < 15) && gemeinsamMitVersichertemElternteil

/-- § 5 Abs 3: in der Pensionsversicherung Notare nach dem NVG 1972 (Stand 31. Dezember 2019) oder in die Vorsorge nach dem
    Notarversorgungsgesetz einbezogene Personen.
    @key p5/abs3/satz1 -/
def notarAusnahme (nvg1972 notarVorsorge : Bool) : Bool := nvg1972 || notarVorsorge

/-- § 5 insgesamt: Ist die Person in diesem Zweig ausgenommen? `altAusnahme`: §§ 262 Abs 3 und 263 Abs 4 halten eine
    frühere Ausnahme von der Krankenversicherung. Die Unfallversicherung nennt § 5 nicht. -/
def ausgenommenNachP5 (z : Option Pflicht.Zweig) (jagd : Wertung) (orden kind notar altAusnahme : Bool) : Wertung :=
  match z with
  | none => .nein
  | some .kranken => Wertung.oder jagd (.ofBool (orden || kind || altAusnahme))
  | some .pension => Wertung.oder jagd (.ofBool (orden || notar))

/-! ## Sätze -/

/-- Befund: 150 Euro reichen, 149 Euro nur beim überwiegenden Lebensunterhalt; Gesellschafter nach Z 1a brauchen die Grenze
    nicht. -/
theorem uv_grenzen :
    uvGrenze (.festgestellt 150) .nein false false = .ja ∧ uvGrenze (.festgestellt 149) .nein false false = .nein ∧
    uvGrenze (.festgestellt 149) .ja false false = .ja ∧ uvGrenze .nichtGeringfuegig .nein false false = .nein ∧
    uvGrenze .nichtGeringfuegig .ja false false = .ja ∧ uvGrenze .nichtAnders .nein false false = .ja ∧
    uvGrenze (.festgestellt 0) .nein true false = .ja ∧ uvGrenze (.festgestellt 500) .nein false true = .offen := by decide

/-- Befund: Die reine Jagdpacht ohne überwiegenden Lebensunterhalt ist ausgenommen, mit ihm nicht. -/
theorem jagdpacht :
    jagdFischereipacht true .nein = .ja ∧ jagdFischereipacht true .ja = .nein ∧ jagdFischereipacht false .nein = .nein ∧
    jagdFischereipacht true .offen = .offen := by decide

/-- Befund: Bei gemeinsamer Betriebsführung mit 14 ausgenommen, mit 15 nicht; ohne sie nie nach Abs 2. -/
theorem kinder_unter_15 :
    kindUnter15 true 14 true = true ∧ kindUnter15 true 15 true = false ∧ kindUnter15 false 14 true = false ∧
    ∀ alter, kindUnter15 true alter false = false :=
  ⟨by decide, by decide, by decide, fun a => by simp [kindUnter15]⟩

/-- Befund: Keine Ausnahme des § 5 wirkt in der Unfallversicherung. -/
theorem uv_ohne_ausnahme (j : Wertung) (o k n a : Bool) : ausgenommenNachP5 none j o k n a = .nein := rfl

/-! ## Beispiele -/

example : uvGruppeZ1 true false = true ∧ uvGruppeZ1 false true = true ∧ uvGruppeZ1 false false = false ∧
    uvAngehoeriger true true false = true ∧ uvAngehoeriger true true true = false ∧ uvAngehoeriger true false false = false ∧
    uvAngehoeriger false true false = false := by decide

example : uvPflicht true .ja = .ja ∧ uvPflicht false .ja = .nein ∧ uvPflicht true .offen = .offen := by decide

example : uvEwDrittel 200 100 0 0 0 0 0 = 300 ∧ uvEwDrittel 100 0 50 0 0 0 0 = 450 ∧ uvEwDrittel 100 0 0 75 0 0 0 = 450 ∧
    uvEwDrittel 100 0 0 74 0 0 0 = 448 ∧ uvEwDrittel 100 0 0 0 60 10 0 = 450 ∧ uvEwDrittel 0 0 0 0 0 0 150 = 450 ∧
    uvEwReicht 450 = true ∧ uvEwReicht 449 = false := by decide

example : uvEwWirksamAb true ⟨2026, 5, 9⟩ = ⟨2026, 6, 1⟩ ∧ uvEwWirksamAb false ⟨2026, 5, 9⟩ = ⟨2026, 7, 1⟩ := by decide

example : uvImVerlassverfahren true true false = true ∧ uvImVerlassverfahren true false true = true ∧
    uvImVerlassverfahren true false false = false ∧ uvImVerlassverfahren false true true = false := by decide

example : kvTeil (.pension false true) = true ∧ kvTeil (.pension true true) = false ∧ kvTeil (.pension false false) = false ∧
    kvTeil (.wehrdienstKind true false false) = true ∧ kvTeil (.wehrdienstKind true true false) = false ∧
    kvTeil (.wehrdienstKind true false true) = false ∧ kvTeil (.wehrdienstKind false false false) = false ∧
    kvTeil (.kinderbetreuungsgeld true) = true ∧ kvTeil (.kinderbetreuungsgeld false) = false ∧
    kvTeil (.familienzeitbonus true) = true ∧ kvTeil (.familienzeitbonus false) = false := by decide

example : pvTeil .bsvg .wehrdienst = .ja ∧ pvTeil .asvgGsvgOderFsvg .wehrdienst = .nein ∧ pvTeil .sonst .zivildienst = .nein ∧
    pvTeil .bsvg .zivildienst = .ja ∧ pvTeil .sonst (.uebergangsgeld false) = .ja ∧ pvTeil .bsvg (.uebergangsgeld true) = .nein ∧
    pvTeil .bsvg (.erziehung 48 false true) = .ja ∧ pvTeil .bsvg (.erziehung 49 false true) = .nein ∧
    pvTeil .bsvg (.erziehung 60 true true) = .ja ∧ pvTeil .bsvg (.erziehung 61 true true) = .nein ∧
    pvTeil .bsvg (.erziehung 0 false true) = .nein ∧ pvTeil .bsvg (.erziehung 1 false true) = .ja ∧
    pvTeil .bsvg (.erziehung 1 false false) = .nein ∧ pvTeil .sonst (.erziehung 1 false true) = .nein ∧
    pvTeil .bsvg .familienzeit = .ja ∧ pvTeil .sonst .familienzeit = .nein ∧ pvTeil .bsvg .wochengeld = .offen := by decide

example : ausgeschlossenNachAbs2 true ⟨1960, 1, 1⟩ ⟨2004, 12, 31⟩ false = true ∧
    ausgeschlossenNachAbs2 true ⟨1954, 12, 31⟩ ⟨2004, 12, 31⟩ false = false ∧
    ausgeschlossenNachAbs2 true ⟨1954, 12, 31⟩ ⟨2005, 1, 1⟩ false = true ∧
    ausgeschlossenNachAbs2 false ⟨1960, 1, 1⟩ ⟨2006, 1, 1⟩ true = false := by decide

example : pvTeilMitAbs2 .bsvg .wehrdienst true = .nein ∧ pvTeilMitAbs2 .bsvg .zivildienst true = .nein ∧
    pvTeilMitAbs2 .bsvg (.erziehung 1 false true) true = .nein ∧ pvTeilMitAbs2 .bsvg .familienzeit true = .ja ∧
    pvTeilMitAbs2 .bsvg .wehrdienst false = .ja := by decide

example : ordensangehoerige true false = true ∧ ordensangehoerige false true = true ∧ ordensangehoerige false false = false ∧
    notarAusnahme true false = true ∧ notarAusnahme false true = true ∧ notarAusnahme false false = false := by decide

example : ausgenommenNachP5 (some .kranken) .nein true false false false = .ja ∧
    ausgenommenNachP5 (some .kranken) .nein false true false false = .ja ∧
    ausgenommenNachP5 (some .kranken) .nein false false true false = .nein ∧
    ausgenommenNachP5 (some .kranken) .nein false false false true = .ja ∧
    ausgenommenNachP5 (some .kranken) .offen false false false false = .offen ∧
    ausgenommenNachP5 (some .pension) .nein false true false true = .nein ∧
    ausgenommenNachP5 (some .pension) .nein false false true false = .ja ∧
    ausgenommenNachP5 (some .pension) .nein true false false false = .ja ∧
    ausgenommenNachP5 (some .pension) .ja false false false false = .ja := by decide

end AustrianLawLean.BSVG.Ausnahmen
