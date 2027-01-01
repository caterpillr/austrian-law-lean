import AustrianLawLean.AMG.Anforderungen
import AustrianLawLean.AMG.Zulassung

/-!
# Wann braucht ein Arzneimittel keine Zulassung? (§§ 7 bis 8a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 7 (`NOR40256794`), § 7a (`NOR40153259`), § 7b (`NOR40256795`), § 8 (`NOR40256796`), § 8a (`NOR40107482`).

* **Grundregel:** „Arzneispezialitäten dürfen im Inland erst abgegeben oder für die Abgabe im Inland bereitgehalten werden, wenn sie vom Bundesamt für Sicherheit im Gesundheitswesen zugelassen sind, es sei denn, es handelt sich um“ zentral zugelassene oder nach dem Arzneiwareneinfuhrgesetz verbrachte Ware (§ 7 Abs 1). Die Prüfung dieser Gründe steht in `AMG.Zulassung`.
* **Ohne Zulassung:** Arzneimittel für neuartige Therapien für einen bestimmten Patienten, lebende Tiere, Blut zur direkten Transfusion, neuverblisterte Arzneimittel, auf Bescheid bestimmte radioaktive Präparate (§ 7 Abs 4, 7 bis 9, 11). Eine eigene Genehmigung genügt bei Gewebe (Abs 6) und im Parallelimport (§ 10c).
* **Ärztliche Bescheinigung:** Eine Ärztin oder ein Zahnarzt mit Berufsberechtigung in Österreich bescheinigt, dass das Mittel „zur Abwehr einer Lebensbedrohung oder schweren gesundheitlichen Schädigung dringend benötigt wird und dieser Erfolg mit einer zugelassenen und verfügbaren Arzneispezialität nach dem Stand der Wissenschaft voraussichtlich nicht erzielt werden kann“ (§ 8 Abs 1 Z 2).
* **Weitere Ausnahmen:** klinische Prüfung, Bundesheer und Auslandsentsendung, Katastrophen, nationale Großereignisse (§ 8 Abs 1) und das Programm für schwerkranke Patienten (§ 8a).
* **Nur die Zulassung:** Die Ausnahmen der §§ 8 und 8a nehmen die Zulassungspflicht weg. Die Verbote der §§ 3 und 4 (`AMG.Anforderungen`) und das Arzneiwareneinfuhrgesetz gelten weiter.
* **Seit wann:** § 7 Abs 1 Z 1, 2, Abs 3 bis 12, § 7b und § 8 Abs 1 Z 2 gelten in dieser Fassung seit 1. Jänner 2024 (§ 95 Abs 22 in der Fassung BGBl. I Nr. 186/2023). Für frühere Tage antwortet das Modell `offen`.

## Rechtsprechung

* **Abgabe und Behandlung:** Die Ausnahme des § 8 Abs 1 Z 2 richtet sich nicht an Ärztinnen und Ärzte, soweit sie nicht als Abgeber handeln; die Verabreichung durch die behandelnde Person ist keine Abgabe (VwGH Ro 2016/09/0001, 28. März 2017, ECLI:AT:VWGH:2017:RO2016090001.J02, zur Fassung BGBl. I Nr. 153/2005). Das Modell rechnet nur Abgeben und Bereithalten; ob berufsrechtlich etwas zu beachten ist, rechnet es nicht.
* **Abgelaufene Ware:** Auch unter § 8 Abs 1 Z 2 bleibt die Abgabe abgelaufener Arzneispezialitäten unzulässig (VwGH 2013/10/0103, 17. Dezember 2014, ECLI:AT:VWGH:2014:2013100103.Y03, nur der Rechtssatz gelesen). Dazu `AMG.Anforderungen.verbotenNachP4Abs3`.

## Annahmen

* **§ 7a Abs 2 und § 8:** Für das Bewilligungsverfahren nach § 7a gelten die §§ 8 bis 25 sinngemäß. Ob damit auch die Ausnahmen des § 8 die Bewilligung ersetzen, ist offen (Lesart).
* **Beweis durch Bescheinigung (§ 8 Abs 1 Z 2):** Die Bescheinigung muss beide Punkte enthalten, die Dringlichkeit und das Fehlen einer voraussichtlich wirksamen zugelassenen Alternative.

## Nicht modelliert

* @nicht-modelliert p7/abs5: Pflicht zur Nachbeobachtung trifft, wer ein Mittel nach Abs 4 anwendet; Art und Maß bestimmt der Einzelfall.
* @nicht-modelliert p7b/abs2: Verordnungsermächtigung zum Verfahren, mit Kriterien für die Auswahl des Inhabers.
* @nicht-modelliert p8a/abs3: Verordnungsermächtigung zum Verfahren.
* @nicht-modelliert p7a/abs2: Verweis auf das Verfahrensrecht der §§ 8 bis 25 mit eigenem Unterlagenmaß; die Behörde entscheidet über die Vollständigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 8a AMG: Zulassungspflicht mit Ausnahmen, Bescheinigung, Compassionate use, radioaktive Präparate | `amg_ohne_zulassung_abgabe_nach_bescheinigung`, `amg_ausnahme_laesst_verbote`, `amg_abgabe_wie_alt`

namespace AustrianLawLean.AMG.Zulassungspflicht

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 8 Abs 1: Ausnahmen mit ihren Bedingungen -/

/-- § 8 Abs 1 Z 2: die ärztliche oder zahnärztliche Bescheinigung. -/
structure Bescheinigung where
  /-- Ausgestellt von einem zur selbständigen Berufsausübung im Inland berechtigten Arzt oder Zahnarzt. -/
  vonBerechtigtem : Bool
  /-- Bescheinigt: dringend benötigt zur Abwehr einer Lebensbedrohung oder schweren gesundheitlichen Schädigung. -/
  dringend : Bool
  /-- Bescheinigt: mit einer zugelassenen und verfügbaren Spezialität voraussichtlich nicht erreichbar. -/
  ohneAlternative : Bool

/-- § 8 Abs 1 Z 2: Die Bescheinigung trägt die Ausnahme.
    * @key p8/abs1/z2 -/
def bescheinigungTraegt (b : Bescheinigung) : Bool := b.vonBerechtigtem && b.dringend && b.ohneAlternative

/-- Die Fälle des § 8 Abs 1 und des § 8a. -/
structure Ausnahmefaelle where
  /-- § 8 Abs 1 Z 1: für nichtklinische oder klinische Prüfungen oder klinische Versuche bestimmt. -/
  pruefung : Bool
  /-- § 8 Abs 1 Z 2. -/
  bescheinigung : Bescheinigung
  /-- Z 3 lit a: für den Fall eines Einsatzes des Bundesheeres nach dem Wehrgesetz 2001. -/
  bundesheerEinsatz : Bool
  /-- Z 3 lit b: zur Vorbereitung einer Entsendung nach dem KSE-BVG oder während ihr. -/
  entsendung : Bool
  /-- Z 3: Erfolg mit einer zugelassenen und verfügbaren Spezialität nicht erzielbar. -/
  ohneAlternativeEinsatz : Bool
  /-- Z 4: Vorbeugung vor oder im Zusammenhang mit einer Gefahr durch Katastrophe, Terror oder Krieg. -/
  gefahrensituation : Bool
  /-- Z 4: Erfolg mit einer zugelassenen und verfügbaren Spezialität nicht erzielbar. -/
  ohneAlternativeGefahr : Bool
  /-- Z 5: für Ärzte oder Sanitäter aus dem Ausland bei einem nationalen Großereignis (§ 26a Sanitätergesetz). -/
  grossereignisAusland : Bool

/-- Kein Fall liegt vor. -/
def keinFall : Ausnahmefaelle := ⟨false, ⟨false, false, false⟩, false, false, false, false, false, false⟩

/-- § 8 Abs 1: Braucht die Arzneispezialität wegen eines dieser Fälle keine Zulassung?
    * @key p8/abs1/satz1
    * @key p8/abs1/z1
    * @key p8/abs1/z3
    * @key p8/abs1/z4
    * @key p8/abs1/z5 -/
def ausnahmeNachP8 (f : Ausnahmefaelle) : Bool :=
  f.pruefung || bescheinigungTraegt f.bescheinigung || ((f.bundesheerEinsatz || f.entsendung) && f.ohneAlternativeEinsatz) ||
  (f.gefahrensituation && f.ohneAlternativeGefahr) || f.grossereignisAusland

/-! ## § 8a: Programm für Patienten ohne Behandlungsmöglichkeit -/

/-- Angaben zu § 8a Abs 1. -/
structure Programm where
  /-- Die Voraussetzungen des Art 3 Abs 1 oder 2 der Verordnung (EG) Nr. 726/2004 sind erfüllt. -/
  zentralFaehig : Bool
  /-- Das Bundesamt hat unter den Voraussetzungen des Art 83 eine Genehmigung erteilt. -/
  genehmigt : Bool

/-- § 8a Abs 1 Satz 1: keine Zulassung nötig, wenn das Programm genehmigt ist.
    * @key p8a/abs1/satz1 -/
def compassionateUse (p : Programm) : Bool := p.zentralFaehig && p.genehmigt

/-- § 8a Abs 1 Satz 2: Wer in das Programm passt: schwere Erkrankung (chronisch zur Invalidität führend, schwer oder lebensbedrohlich) und mit zugelassener und verfügbarer Spezialität nicht zufriedenstellend behandelbar.
    * @key p8a/abs1/satz2 -/
def passtInGruppe (invaliditaetOderSchwerOderLebensbedrohend nichtZufriedenstellendBehandelbar : Wertung) : Wertung :=
  und invaliditaetOderSchwerOderLebensbedrohend nichtZufriedenstellendBehandelbar

/-- § 8a Abs 2: antragsberechtigt ist der Hersteller als Sponsor einer genehmigten Prüfung für das Mittel (Z 1) oder wer die zentrale Genehmigung beantragt hat (Z 2).
    * @key p8a/abs2 -/
def antragsberechtigtProgramm (herstellerUndSponsor antragstellerZentral : Bool) : Bool := herstellerUndSponsor || antragstellerZentral

/-- § 8a Abs 4: Nach der Genehmigung für das Inverkehrbringen muss der Programminhaber die Patienten weiter versorgen, bis das Mittel tatsächlich in Verkehr ist.
    * @key p8a/abs4 -/
def weiterversorgen (genehmigungErteilt tatsaechlichInVerkehr : Bool) : Bool := genehmigungErteilt && !tatsaechlichInVerkehr

/-! ## § 7 Abs 4 bis 11: nicht zulassungspflichtig -/

/-- Fälle des § 7 Abs 4, 6 und 7 bis 9, der Bescheid nach Abs 11 und die Genehmigung nach § 10c. -/
structure Sonderfall where
  /-- Abs 4: Arzneimittel für neuartige Therapien. -/
  neuartigeTherapie : Bool
  /-- Abs 4: auf individuelle ärztliche Verschreibung eigens für einen bestimmten Patienten. -/
  individuellVerschrieben : Bool
  /-- Abs 4: in Österreich nicht routinemäßig hergestellt. -/
  nichtRoutinemaessig : Bool
  /-- Abs 4: zur Anwendung in einer österreichischen Krankenanstalt unter ärztlicher Verantwortung. -/
  inKrankenanstalt : Bool
  /-- Abs 7: lebendes Tier. -/
  lebendesTier : Bool
  /-- Abs 8: Blut oder Blutbestandteil zur direkten Transfusion. -/
  blutTransfusion : Bool
  /-- Abs 9: neuverblistertes Arzneimittel. -/
  neuverblistert : Bool
  /-- Abs 11: ein Bescheid stellt fest, dass die radioaktive Spezialität keiner Zulassung bedarf. -/
  radioaktivBescheid : Bool
  /-- Abs 6: aus menschlichen Zellen oder Gewebe, nicht im Voraus stets gleich hergestellt, Verarbeitungsverfahren nach § 23 Gewebesicherheitsgesetz genehmigt (`gewebeInVerkehr`). -/
  gewebeGenehmigt : Bool
  /-- § 10c Abs 1: Genehmigung für den Vertrieb im Parallelimport (`AMG.Parallelimport.vertriebErlaubt`). -/
  parallelimportGenehmigt : Bool

/-- Kein Sonderfall. -/
def keinSonderfall : Sonderfall := ⟨false, false, false, false, false, false, false, false, false, false⟩

/-- § 7 Abs 4: neuartige Therapie nur mit allen Merkmalen.
    * @key p7/abs4 -/
def neuartigeAusgenommen (s : Sonderfall) : Bool := s.neuartigeTherapie && s.individuellVerschrieben && s.nichtRoutinemaessig && s.inKrankenanstalt

/-- § 7 Abs 4, 7, 8, 9 und 11: Gilt das Mittel nicht als zulassungspflichtige Spezialität?
    * @key p7/abs7
    * @key p7/abs8
    * @key p7/abs9 -/
def sonderfallGreift (s : Sonderfall) : Bool :=
  neuartigeAusgenommen s || s.lebendesTier || s.blutTransfusion || s.neuverblistert || s.radioaktivBescheid

/-- § 7 Abs 10: Generatoren, Kits und Vorstufen radioaktiver Arzneimittel gelten als zulassungspflichtige radioaktive Spezialitäten.
    * @key p7/abs10 -/
def alsRadioaktiveSpezialitaet (radioaktivesArzneimittel generatorKitOderVorstufe : Bool) : Bool := radioaktivesArzneimittel || generatorKitOderVorstufe

/-- § 7 Abs 11 Satz 1: Die sieben Punkte, die der pharmazeutische Unternehmer belegen muss. -/
structure Radioaktiv where
  /-- Z 1: im EWR behördlich zugelassen oder einer Arzneibuch-Monographie entsprechend. -/
  ewrZugelassenOderMonographie : Bool
  /-- Z 2: für die ärztliche Behandlung erforderlich. -/
  erforderlich : Bool
  /-- Z 2: keine gleichwertige Spezialität bei Antragstellung in Österreich zugelassen und verfügbar. -/
  ohneGleichwertige : Bool
  /-- Z 3: voraussichtlich selten angewendet. -/
  seltenAngewendet : Bool
  /-- Z 4: entspricht §§ 3 und 4. -/
  entsprichtP3P4 : Bool
  /-- Z 5: strahlenhygienisch unbedenklich. -/
  strahlenhygienischUnbedenklich : Bool
  /-- Z 6: enthält keine monoklonalen Antikörper. -/
  ohneMonoklonaleAntikoerper : Bool
  /-- Z 7: nicht für die Anwendung in den Liquorraum vorgesehen. -/
  nichtIntrathekal : Bool

/-- § 7 Abs 11: Ist der Bescheid zu erlassen? Er verlangt alle Punkte; fehlt einer, gibt es ihn nicht.
    * @key p7/abs11/satz1
    * @key p7/abs11/z1
    * @key p7/abs11/z2
    * @key p7/abs11/z3
    * @key p7/abs11/z4
    * @key p7/abs11/z5
    * @key p7/abs11/z6
    * @key p7/abs11/z7 -/
def radioaktivBescheidZuErlassen (r : Radioaktiv) : Bool :=
  r.ewrZugelassenOderMonographie && r.erforderlich && r.ohneGleichwertige && r.seltenAngewendet && r.entsprichtP3P4 &&
  r.strahlenhygienischUnbedenklich && r.ohneMonoklonaleAntikoerper && r.nichtIntrathekal

/-- § 7 Abs 11 Satz 2: Der Bescheid ist aufzuheben, wenn eine Voraussetzung nicht mehr oder schon ursprünglich nicht gegeben ist.
    * @key p7/abs11/s1/satz1 -/
def radioaktivBescheidAufheben (bescheidBesteht : Bool) (r : Radioaktiv) : Bool := bescheidBesteht && !radioaktivBescheidZuErlassen r

/-- § 7 Abs 11 Satz 3: Der Unternehmer dokumentiert die Häufigkeit der Anwendung jährlich.
    * @key p7/abs11/s1/satz2 -/
def haeufigkeitDokumentieren (bescheidBesteht : Bool) (monateSeitLetzterDokumentation : Nat) : Bool := bescheidBesteht && decide (12 ≤ monateSeitLetzterDokumentation)

/-! ## § 7 Abs 2: Apothekenherstellung -/

/-- § 7 Abs 2 Satz 2: Wer in der Apotheke nach Abs 2 herstellt, muss kennzeichnen (§ 17) und eine Gebrauchsinformation beigeben (§ 16).
    * @key p7/abs2/satz1
    * @key p7/abs2/satz2
    * @key p7/abs3
    * @key p7/abs12
    * @key p7/abs1 -/
def apothekenKennzeichnungUndGebrauchsinformation (s : Zulassung.Spezialitaet) : Bool := Zulassung.apothekenherstellungGreift s

/-! ## Gesamtprüfung -/

/-- Warum die Abgabe erlaubt ist, oder dass sie verboten ist. -/
inductive Ergebnis where
  /-- Ein Grund des § 7 (`AMG.Zulassung`). -/
  | grund (g : Zulassung.Grund)
  /-- Keine zulassungspflichtige Spezialität nach § 7 Abs 4, 7 bis 9 oder Bescheid nach Abs 11. -/
  | sonderfall
  /-- Gewebe mit genehmigtem Verarbeitungsverfahren (§ 7 Abs 6). -/
  | gewebeVerfahren
  /-- Genehmigter Vertrieb im Parallelimport (§ 10c Abs 1). -/
  | parallelimport
  /-- Ausnahme des § 8 Abs 1. -/
  | ausnahmeP8
  /-- Genehmigtes Programm nach § 8a. -/
  | programmP8a
  /-- Kein Weg: Abgeben und Bereithalten ist verboten. -/
  | verboten
  /-- Das Modell entscheidet für Tage vor dem 1. Jänner 2024 nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 7, 8, 8a, 10c: Darf die Arzneispezialität am Tag `tag` im Inland abgegeben oder bereitgehalten werden? Die Reihenfolge ist nur die der Prüfung. Nicht geprüft sind hier das Arzneiwareneinfuhrgesetz, §§ 3 und 4, die Schutzfrist für Generika (§ 10 Abs 2) und beim Parallelimport zentral zugelassener Ware die Meldung nach § 10c Abs 4. -/
def abgabe (tag : Datum) (s : Zulassung.Spezialitaet) (f : Ausnahmefaelle) (p : Programm) (x : Sonderfall) : Ergebnis :=
  if !Begriff.heutigeFassung tag then .offen
  else match Zulassung.pruefeZulassung s with
    | .erlaubt g => .grund g
    | .verbotenOhneZulassung =>
      if sonderfallGreift x then .sonderfall
      else if x.gewebeGenehmigt then .gewebeVerfahren
      else if x.parallelimportGenehmigt then .parallelimport
      else if ausnahmeNachP8 f then .ausnahmeP8
      else if compassionateUse p then .programmP8a
      else .verboten

/-- **Wie die ältere Prüfung:** Wo `AMG.Zulassung` erlaubt, erlaubt auch die Gesamtprüfung aus demselben Grund. -/
theorem amg_abgabe_wie_alt (s : Zulassung.Spezialitaet) (f : Ausnahmefaelle) (p : Programm) (x : Sonderfall) (g : Zulassung.Grund)
    (h : Zulassung.pruefeZulassung s = .erlaubt g) : abgabe ⟨2027, 1, 1⟩ s f p x = .grund g := by
  have : Begriff.heutigeFassung ⟨2027, 1, 1⟩ = true := by decide
  simp [abgabe, this, h]

/-- Eine Spezialität ohne jeden Grund. -/
def ohneGrund : Zulassung.Spezialitaet := {}

/-- Das Programm, das nicht besteht. -/
def keinProgramm : Programm := ⟨false, false⟩

/-- **Bescheinigung:** Mit der vollständigen ärztlichen Bescheinigung ist die Abgabe ohne Zulassung erlaubt, ohne sie nicht. -/
theorem amg_ohne_zulassung_abgabe_nach_bescheinigung :
    abgabe ⟨2027, 1, 1⟩ ohneGrund { keinFall with bescheinigung := ⟨true, true, true⟩ } keinProgramm keinSonderfall = .ausnahmeP8 ∧
    abgabe ⟨2027, 1, 1⟩ ohneGrund keinFall keinProgramm keinSonderfall = .verboten := by
  decide

/-- **Nur die Zulassung:** Die Bescheinigung ersetzt keine Sicherheit; ist diese nicht gesichert, bleibt das Inverkehrbringen nach § 3 verboten. -/
theorem amg_ausnahme_laesst_verbote :
    abgabe ⟨2027, 1, 1⟩ ohneGrund { keinFall with bescheinigung := ⟨true, true, true⟩ } keinProgramm keinSonderfall = .ausnahmeP8 ∧
    Anforderungen.verbotenNachP3 ⟨2027, 1, 1⟩ .ja .nein = .ja := by
  decide

/-- Jede Ausnahme mit allen Bedingungen und jede Bedingung, die fehlen kann. -/
theorem amg_zulassung_ausnahme_beispiele :
    ausnahmeNachP8 { keinFall with pruefung := true } = true ∧ ausnahmeNachP8 keinFall = false ∧
    ausnahmeNachP8 { keinFall with bescheinigung := ⟨false, true, true⟩ } = false ∧ ausnahmeNachP8 { keinFall with bescheinigung := ⟨true, false, true⟩ } = false ∧
    ausnahmeNachP8 { keinFall with bescheinigung := ⟨true, true, false⟩ } = false ∧
    ausnahmeNachP8 { keinFall with bundesheerEinsatz := true, ohneAlternativeEinsatz := true } = true ∧
    ausnahmeNachP8 { keinFall with entsendung := true, ohneAlternativeEinsatz := true } = true ∧
    ausnahmeNachP8 { keinFall with entsendung := true } = false ∧ ausnahmeNachP8 { keinFall with ohneAlternativeEinsatz := true } = false ∧
    ausnahmeNachP8 { keinFall with gefahrensituation := true, ohneAlternativeGefahr := true } = true ∧
    ausnahmeNachP8 { keinFall with gefahrensituation := true } = false ∧ ausnahmeNachP8 { keinFall with ohneAlternativeGefahr := true } = false ∧
    ausnahmeNachP8 { keinFall with grossereignisAusland := true } = true ∧
    compassionateUse ⟨true, true⟩ = true ∧ compassionateUse ⟨true, false⟩ = false ∧ compassionateUse ⟨false, true⟩ = false ∧
    passtInGruppe .ja .ja = .ja ∧ passtInGruppe .ja .nein = .nein ∧ passtInGruppe .nein .ja = .nein ∧
    antragsberechtigtProgramm true false = true ∧ antragsberechtigtProgramm false true = true ∧ antragsberechtigtProgramm false false = false ∧
    weiterversorgen true false = true ∧ weiterversorgen true true = false ∧ weiterversorgen false false = false := by
  decide

/-- Sonderfälle und Gesamtprüfung mit jedem Ausgang. -/
theorem amg_sonderfall_beispiele :
    neuartigeAusgenommen ⟨true, true, true, true, false, false, false, false, false, false⟩ = true ∧
    neuartigeAusgenommen ⟨false, true, true, true, false, false, false, false, false, false⟩ = false ∧
    neuartigeAusgenommen ⟨true, false, true, true, false, false, false, false, false, false⟩ = false ∧
    neuartigeAusgenommen ⟨true, true, false, true, false, false, false, false, false, false⟩ = false ∧
    neuartigeAusgenommen ⟨true, true, true, false, false, false, false, false, false, false⟩ = false ∧
    sonderfallGreift { keinSonderfall with lebendesTier := true } = true ∧ sonderfallGreift { keinSonderfall with blutTransfusion := true } = true ∧
    sonderfallGreift { keinSonderfall with neuverblistert := true } = true ∧ sonderfallGreift { keinSonderfall with radioaktivBescheid := true } = true ∧
    sonderfallGreift keinSonderfall = false ∧
    alsRadioaktiveSpezialitaet false true = true ∧ alsRadioaktiveSpezialitaet true false = true ∧ alsRadioaktiveSpezialitaet false false = false ∧
    abgabe ⟨2027, 1, 1⟩ { zugelassen := true } keinFall keinProgramm keinSonderfall = .grund .zulassung ∧
    abgabe ⟨2027, 1, 1⟩ ohneGrund keinFall keinProgramm { keinSonderfall with neuverblistert := true } = .sonderfall ∧
    abgabe ⟨2027, 1, 1⟩ ohneGrund keinFall keinProgramm { keinSonderfall with gewebeGenehmigt := true } = .gewebeVerfahren ∧
    abgabe ⟨2027, 1, 1⟩ ohneGrund keinFall keinProgramm { keinSonderfall with parallelimportGenehmigt := true } = .parallelimport ∧
    abgabe ⟨2027, 1, 1⟩ ohneGrund keinFall ⟨true, true⟩ keinSonderfall = .programmP8a ∧
    abgabe ⟨2023, 12, 31⟩ ohneGrund keinFall keinProgramm keinSonderfall = .offen ∧
    abgabe ⟨2024, 1, 1⟩ ohneGrund keinFall keinProgramm keinSonderfall = .verboten ∧
    apothekenKennzeichnungUndGebrauchsinformation { monographie := true, inApothekeHergestellt := true, direktAnVerbraucher := true } = true ∧
    apothekenKennzeichnungUndGebrauchsinformation ohneGrund = false := by
  decide

/-- Der Bescheid für radioaktive Spezialitäten: jeder der Punkte ist nötig; bei Wegfall ist er aufzuheben; jährliche Dokumentation. -/
theorem amg_radioaktiv_beispiele :
    radioaktivBescheidZuErlassen ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    radioaktivBescheidZuErlassen ⟨false, true, true, true, true, true, true, true⟩ = false ∧ radioaktivBescheidZuErlassen ⟨true, false, true, true, true, true, true, true⟩ = false ∧
    radioaktivBescheidZuErlassen ⟨true, true, false, true, true, true, true, true⟩ = false ∧ radioaktivBescheidZuErlassen ⟨true, true, true, false, true, true, true, true⟩ = false ∧
    radioaktivBescheidZuErlassen ⟨true, true, true, true, false, true, true, true⟩ = false ∧ radioaktivBescheidZuErlassen ⟨true, true, true, true, true, false, true, true⟩ = false ∧
    radioaktivBescheidZuErlassen ⟨true, true, true, true, true, true, false, true⟩ = false ∧ radioaktivBescheidZuErlassen ⟨true, true, true, true, true, true, true, false⟩ = false ∧
    radioaktivBescheidAufheben true ⟨true, true, true, true, true, true, true, false⟩ = true ∧ radioaktivBescheidAufheben true ⟨true, true, true, true, true, true, true, true⟩ = false ∧
    radioaktivBescheidAufheben false ⟨true, true, true, true, true, true, true, false⟩ = false ∧
    haeufigkeitDokumentieren true 12 = true ∧ haeufigkeitDokumentieren true 11 = false ∧ haeufigkeitDokumentieren false 24 = false := by
  decide

/-! ## § 7 Abs 6, § 7a, § 7b -/

/-- Ergebnis für § 7 Abs 6. -/
inductive Gewebe where
  /-- Auf Grund der Genehmigung nach § 23 Gewebesicherheitsgesetz erlaubt. -/
  | erlaubtMitGenehmigung
  /-- Aus diesem Absatz ergibt sich nichts. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 6: Spezialitäten aus menschlichen Zellen oder Gewebe, die nicht im Voraus gleich hergestellt und abgegeben werden, dürfen auf Grund der Genehmigung des Verarbeitungsverfahrens in Verkehr gebracht werden. Ohne Genehmigung bleibt es offen.
    * @key p7/abs6 -/
def gewebeInVerkehr (ausMenschlichemGewebe imVorausGleich genehmigungP23 : Bool) : Gewebe :=
  if ausMenschlichemGewebe && !imVorausGleich && genehmigungP23 then .erlaubtMitGenehmigung else .offen

/-- Ergebnis für § 7a Abs 1. -/
inductive HerstellungsverfahrenErgebnis where
  /-- § 7a erfasst das Mittel nicht (kein Antigen oder wird im Voraus gleich hergestellt; dann gilt § 7). -/
  | nichtErfasst
  /-- Das Verfahren ist bewilligt. -/
  | erlaubt
  /-- Ohne Bewilligung darf nicht abgegeben werden. -/
  | verboten
  /-- Ob eine Ausnahme des § 8 die Bewilligung ersetzt, ist offen (Lesart). -/
  | offen
  deriving DecidableEq, Repr

/-- § 7a Abs 1: Arzneimittel mit Antigenen oder Halbantigenen zur Erkennung von Abwehrstoffen, Desensibilisierung oder Hyposensibilisierung, die nicht wie eine Spezialität im Voraus gleich hergestellt werden, brauchen die Bewilligung des Herstellungsverfahrens.
    * @key p7a/abs1 -/
def antigenMittel (antigenZweck wieSpezialitaet bewilligt ausnahmeP8 : Bool) : HerstellungsverfahrenErgebnis :=
  if !antigenZweck || wieSpezialitaet then .nichtErfasst
  else if bewilligt then .erlaubt
  else if ausnahmeP8 then .offen
  else .verboten

/-- § 7b Abs 1: Darf der Minister eine in einem anderen EWR-Staat zugelassene Spezialität aus Gründen der öffentlichen Gesundheit zulassen, wenn weder Zulassung noch Antrag vorliegt? ‚kann‘: das Ergebnis `ja` heißt nur, dass er darf.
    * @key p7b/abs1 -/
def ministerDarfZulassen (tag : Datum) (zulassungOderAntrag inEwrZugelassen : Bool) (gruendeOeffentlicheGesundheit : Wertung) : Wertung :=
  if !Begriff.heutigeFassung tag then .offen
  else und (ofBool (!zulassungOderAntrag && inEwrZugelassen)) gruendeOeffentlicheGesundheit

/-- § 8 Abs 2: Informationspflicht bei einem Antrag auf Kostenübernahme für eine nicht zugelassene Spezialität: Auf Aufforderung sind dem Sozialversicherungsträger unverzüglich und unentgeltlich Informationen mindestens wie in der Fachinformation zu geben.
    * @key p8/abs2 -/
def informationAnSozialversicherung (antragKostenuebernahme aufforderung herstellerImporteurOderMeldeberechtigter : Bool) : Bool :=
  antragKostenuebernahme && aufforderung && herstellerImporteurOderMeldeberechtigter

/-- Gewebe, Antigene, § 7b und § 8 Abs 2. -/
theorem amg_zulassung_weitere_beispiele :
    gewebeInVerkehr true false true = .erlaubtMitGenehmigung ∧ gewebeInVerkehr true false false = .offen ∧ gewebeInVerkehr true true true = .offen ∧
    gewebeInVerkehr false false true = .offen ∧
    antigenMittel true false true false = .erlaubt ∧ antigenMittel true false false false = .verboten ∧ antigenMittel true false false true = .offen ∧
    antigenMittel false false false false = .nichtErfasst ∧ antigenMittel true true false false = .nichtErfasst ∧
    ministerDarfZulassen ⟨2027, 1, 1⟩ false true .ja = .ja ∧ ministerDarfZulassen ⟨2027, 1, 1⟩ true true .ja = .nein ∧
    ministerDarfZulassen ⟨2027, 1, 1⟩ false false .ja = .nein ∧ ministerDarfZulassen ⟨2027, 1, 1⟩ false true .nein = .nein ∧
    ministerDarfZulassen ⟨2027, 1, 1⟩ false true .offen = .offen ∧ ministerDarfZulassen ⟨2023, 12, 31⟩ false true .ja = .offen ∧
    ministerDarfZulassen ⟨2024, 1, 1⟩ false true .ja = .ja ∧
    informationAnSozialversicherung true true true = true ∧ informationAnSozialversicherung false true true = false ∧
    informationAnSozialversicherung true false true = false ∧ informationAnSozialversicherung true true false = false := by
  decide

example : keinFall = ⟨false, ⟨false, false, false⟩, false, false, false, false, false, false⟩ := rfl
example : keinSonderfall = ⟨false, false, false, false, false, false, false, false, false, false⟩ := rfl
example : keinProgramm = ⟨false, false⟩ := rfl

end AustrianLawLean.AMG.Zulassungspflicht
