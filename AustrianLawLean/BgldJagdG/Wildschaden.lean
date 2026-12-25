import AustrianLawLean.Grundlagen.Fristende

/-!
# Bgld. Jagdgesetz 2017: Ersatz von Jagd- und Wildschäden (§§ 105, 109, 110, 112)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Burgenländisches Jagdgesetz 2017 (Gesetzesnummer 20001124):
§ 105 (`LBG40018993`), § 109 (`LBG40018997`), § 110 (`LBG40018998`), § 112 (`LBG40019000`), § 170 Abs 4 (`LBG40026698`), § 171 Abs 3 und 7 (`LBG40026699`). Das RIS führt für jede dieser
Bestimmungen außer §§ 170 und 171 die Fassung ab 1. Mai 2017.

Zitate:
* **§ 105 Abs 2 Satz 2:** „Diese Höchsthaftungsgrenze für den zu ersetzenden Wildschaden für ein Jagdjahr errechnet sich pro
  Jagdrevier aus der gesamten Jagdgebietsfläche in Hektar mit dem Multiplikator 30.“
* **§ 105 Abs 2 Satz 4:** „Generell haben die oder der Jagdausübungsberechtigte der geschädigten Person einen Beitrag in der
  Höhe von 90% des Wildschadens zu leisten.“
* **§ 105 Abs 3 Satz 2:** „Wird seitens der oder des Jagdausübungsberechtigten einer derartigen Vereinbarung oder Verfügung nicht
  nachgekommen oder erfolgen Kirrungen ohne schriftliche Zustimmung gemäß § 88 Abs. 1, so hat der oder die
  Jagdausübungsberechtigte den Wildschaden zur Gänze zu tragen.“
* **§ 109 Abs 2 Satz 1:** „Landwirtschaftliche Kulturen mit einem Rohertrag von mehr als 5 000 Euro pro Hektar, ausgenommen
  Weingärten, sind den Kulturen des Abs. 1 gleichgestellt, sofern sie nicht ortsüblich sind.“
* **§ 112 Abs 1 Satz 1:** „Jagd- oder Wildschäden sind von der geschädigten Person binnen zwei Wochen, bei Wald binnen vier
  Wochen, nachdem ihr der Schaden bekannt wurde, bei der oder dem Jagdausübungsberechtigten oder deren oder dessen
  Bevollmächtigten nachweislich geltend zu machen.“
* **§ 112 Abs 3 Satz 2:** „Nach Ablauf von sechs Monaten - bei Waldschäden von zwölf Monaten - nach Eintritt des Schadens kann
  ein Ersatz nicht mehr geltend gemacht werden.“
* **§ 112 Abs 4 Satz 2:** „Dazu hat die oder der Geschädigte das Schlichtungsorgan rechtzeitig spätestens eine Woche vor dem
  voraussichtlichen Erntezeitpunkt nachweislich zu verständigen.“
* **§ 171 Abs 7:** „Hasendichte Zäune mit einer Höhe von mindestens 120 cm, die am 1. Mai 2017 bereits bestanden haben, gelten bis
  1. Jänner 2023 als Vorkehrungen im Sinne des § 109 Abs. 3.“
* **§ 170 Abs 4:** „§ 105 Abs. 2 und 3 treten mit 1. Jänner 2018 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 105, 109, 110 und 112 stehen seit dem 1. Mai 2017 in dieser Fassung; § 105 Abs 2 und 3 (Höchstgrenze und
Hundertsätze) treten aber erst mit 1. Jänner 2018 in Kraft (§ 170 Abs 4). § 171 Abs 3 und 7 (Übergang) ist gelesen. Die
Funktionen mit Datum geben für frühere Schäden `none` (**Lesart:** maßgeblich ist der Tag des Schadens).

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Bgld §105"` und `§112`, Justiz: 0 Treffer; `--gericht Lvwg "Bgld JagdG 2017
§112"`: 4 Treffer, `§105`: 1 Treffer), 25. Dezember 2026.
* LVwG Burgenland E 025/10/2021.012/009 vom 24. März 2022 (`ECLI:AT:LVWGBU:2022:E.025.10.2021.012.009`): »Die im Bgld. JagdG
  vorgesehenen Fristen zur Geltendmachung von Jagd- und Wildschäden sind keine Ordnungsfristen«.
* LVwG Burgenland E 025/15/2024.003/002 vom 29. Mai 2024 (`ECLI:AT:LVWGBU:2024:E.025.15.2024.003.002`): Eine Eingabe an die Behörde binnen
  sechs Monaten ohne die Angaben und den Nachweis des § 112 Abs 1 wahrte den Anspruch nicht (nur im Entscheidungstext). Dort fehlten
  beides, die Angaben und der Nachweis.
* LVwG Burgenland E 025/10/2021.012/009 und E 025/15/2025.003/018 (21. Mai 2026) zählen im Entscheidungstext die Grundstücksnummern
  und das Schadensausmaß zu den ‚Mindestvoraussetzungen einer Wildschadensmeldung‘, ‚soll der Anspruch nicht verlustig gehen‘.

## Befunde

* **Fehlen nur die Angaben, bleibt es offen:** § 112 Abs 1 Satz 2 verlangt die Angaben, nennt aber keine Rechtsfolge; die
  Verlustfolge des Abs 3 knüpft an die Geltendmachung ‚nach Abs. 1 und 2‘. **Lesart:** Das LVwG Burgenland zählt die Angaben zu den
  Mindestvoraussetzungen (siehe Rechtsprechung); das Modell gibt `offen`. Fehlt der Nachweis (Satz 1), ist die Meldung nicht
  wirksam, außer bei Verhinderung.
* **Nach zwei Wochen, bei Wald nach vier, ist der Anspruch weg, außer bei Verhinderung:** Die Meldefrist ist eine
  Ausschlussfrist. Ohne unvorhergesehenes oder unabwendbares Ereignis ohne eigenes Verschulden erlischt der Anspruch.
* **Sechs oder zwölf Monate ohne Nachsicht:** Nach der Höchstfrist hilft auch eine Verhinderung nicht.
* **Höchstens 30 Euro je Hektar und Jagdjahr (`aliquot_summe_le`):** Übersteigen die Beiträge eines Jagdreviers die
  Höchsthaftungsgrenze, wird jeder Anspruch anteilig gekürzt; die Summe der Zahlungen bleibt darunter. Ob die Grenze auch
  gilt, wo der Schaden nach Abs 3 zur Gänze zu tragen ist, sagt der Text nicht.

## Nicht modelliert

* `haftet` prüft die Vorkehrungen und Ausschlüsse der §§ 109 und 110 Abs 3 nicht; `kulturErsatz` und `ernteAusschluss` stehen
  für sich.
* Schäden durch Wechselwild (§ 106) und aus Gehegen ausgebrochenes Wild (§ 107), Rückgriff (§ 108), abweichende Übereinkommen
  mit den einzelnen Grundbesitzern (§ 105 Abs 4; dann ordentlicher Rechtsweg).
* § 109 Abs 4 und 5 (Schneelage, Abschuss in Baumschulen auf Aufforderung), Abs 6 (Verständigung von der Aussaat; nur als
  Tatsache `mitteilungspflichtVerletzt`), § 110 Abs 1, 2, 4 und 5 (Schadensberechnung).
* § 112 Abs 1 Satz 3 (Behinderung vereinbarter Abwehrmaßnahmen), Abs 2 Satz 2 und 3 (Protokolle, Besichtigung), Abs 5
  (Vergleich), das Verfahren vor der Bezirksverwaltungsbehörde (§ 113) und die Kosten (§ 114).
* Bei Tragen zur Gänze (§ 105 Abs 3 Satz 2) sagt der Text nicht, ob die Höchsthaftungsgrenze noch gilt; `aliquot` rechnet nur
  mit dem, was der Aufrufer als Beitrag einsetzt.
* Die Fristenunterbrechungen und -hemmungen des Jahres 2020 wegen COVID-19: nicht gelesen und nicht gerechnet.
* Schäden vor dem 1. Mai 2017: `none`. Nach § 171 Abs 3 gilt für Schäden, die vor der Kundmachung des Gesetzes entstanden und
  gemeldet waren, das Bgld. Jagdgesetz 2004; die übrigen Fälle des Übergangs sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 109, 110, 112 Bgld. Jagdgesetz 2017 | `aliquot_summe_le`, `aliquot_le_eigen`

namespace AustrianLawLean.BgldJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion Ende)

/-- Beginn der modellierten Fassung der §§ 105, 109, 110 und 112. -/
def geltungsbeginn : Datum := ⟨2017, 5, 1⟩
/-- § 170 Abs 4: Inkrafttreten des § 105 Abs 2 und 3. -/
def beginnQuote : Datum := ⟨2018, 1, 1⟩

/-! ## Haftung (§ 105 Abs 1) -/

/-- Wer den Schaden verursacht hat (§ 105 Abs 1 Z 1 und 2). -/
inductive Verursacher where
  /-- Z 1: bei Ausübung der Jagd die oder der Jagdausübungsberechtigte, Jagdgäste, Jagdschutzorgane, Treiber oder deren Hunde. -/
  | jagdpersonen
  /-- Z 2: Wild. -/
  | wild
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Schadens. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- An Grund und Boden oder an noch nicht eingebrachten Erzeugnissen. -/
  anGrundOderErzeugnissen : Bool
  /-- Innerhalb des Jagdgebiets (nur Wildschaden, Z 2). -/
  imJagdgebiet : Bool
  /-- Auf einem Grundstück, auf dem nach § 20 Abs 1 und 2 die Jagd ruht (nur Wildschaden). -/
  jagdRuht : Bool
  /-- Von ganzjährig geschonten Wildarten verursacht (nur Wildschaden). -/
  ganzjaehrigGeschont : Bool
  deriving DecidableEq, Repr

/-- § 105 Abs 1: Ist der Schaden nach diesem Gesetz zu ersetzen? `none` vor dem 1. Mai 2017; `some false` heißt nur, dass
    § 105 ihn nicht erfasst. Die Vorkehrungen und Ausschlüsse der §§ 109 und 110 sind hier nicht geprüft. -/
def haftet (tag : Datum) (s : Schaden) : Option Bool :=
  if Datum.lt tag geltungsbeginn then none
  else some (s.anGrundOderErzeugnissen && match s.verursacher with
    | .jagdpersonen => true
    | .wild => s.imJagdgebiet && !s.jagdRuht && !s.ganzjaehrigGeschont)

/-! ## Gärten und wertvolle Kulturen (§ 109 Abs 1 bis 3) -/

/-- Flächen eines Anbaujahres in Ar (100 Ar sind ein Hektar). -/
structure Anbaujahr where
  /-- Mit der Kulturart gesäte oder bepflanzte Fläche in der Katastralgemeinde. -/
  kulturAr : Nat
  /-- Landwirtschaftliche Nutzfläche der Katastralgemeinde. -/
  nutzflaecheAr : Nat
  deriving DecidableEq, Repr

/-- § 109 Abs 2 Satz 2: In diesem Jahr mehr als 1 % der Nutzfläche und mindestens 10 ha. -/
def Anbaujahr.erreicht (j : Anbaujahr) : Bool :=
  decide (j.nutzflaecheAr < 100 * j.kulturAr) && decide (1000 ≤ j.kulturAr)

/-- § 109 Abs 2 Satz 2: Ortsüblich ist eine Kulturart, die in den vergangenen fünf Jahren „jeweils“ die Schwellen erreicht hat.
    `none`, wenn nicht genau fünf Jahre angegeben sind. -/
def ortsueblich (jahre : List Anbaujahr) : Option Bool :=
  if jahre.length = 5 then some (jahre.all Anbaujahr.erreicht) else none

/-- Brauchen die Kulturen Vorkehrungen (§ 109 Abs 1, Abs 2)? `garten`: Obst-, Gemüse- oder Ziergarten, Baum- oder Rebschule,
    Christbaumkultur, Forstgarten oder einzelstehender Baum. Der Rohertrag in Cent je Hektar. -/
def brauchtVorkehrungen (garten weingarten : Bool) (rohertragCentJeHektar : Nat) (ueblich : Bool) : Bool :=
  garten || (!weingarten && decide (500000 < rohertragCentJeHektar) && !ueblich)

/-- § 109 Abs 1: Bei solchen Kulturen ist der Wildschaden nur zu ersetzen, wenn erwiesen ist, dass vergeblich Vorkehrungen
    getroffen wurden (`vergeblichGeschuetzt`; was genügt, sagt § 109 Abs 3 und bleibt Tatsache bis auf die Zäune). -/
def kulturErsatz (braucht vergeblichGeschuetzt : Bool) : Bool := !braucht || vergeblichGeschuetzt

/-- § 109 Abs 3 letzter Satz: Baum- und Rebschulen und Intensivobstanlagen sind durch eine hasendichte, mindestens 200 cm hohe
    Einfriedung zu schützen. § 171 Abs 7: Ein am 1. Mai 2017 bestehender hasendichter Zaun ab 120 cm galt „bis 1. Jänner 2023“
    als Vorkehrung; ob der 1. Jänner 2023 selbst noch dazugehört, ist offen. `none` vor dem 1. Mai 2017. -/
def einfriedungGenuegt (tag : Datum) (hasendicht : Bool) (hoeheCm : Nat) (bestandAm1Mai2017 : Bool) : Option Wertung :=
  if Datum.lt tag geltungsbeginn then none
  else some <|
    if !hasendicht then .nein
    else if 200 ≤ hoeheCm then .ja
    else if !bestandAm1Mai2017 || decide (hoeheCm < 120) || Datum.lt ⟨2023, 1, 1⟩ tag then .nein
    else if tag = ⟨2023, 1, 1⟩ then .offen else .ja

/-! ## Erntereife Erzeugnisse (§ 110 Abs 3) -/

/-- § 110 Abs 3: Ist der Wildschaden an erntereifen oder geernteten, noch nicht eingebrachten Erzeugnissen ausgeschlossen? -/
def ernteAusschluss (haetteEingebrachtWerdenKoennen imFreienLagerbar vorkehrungenUnterlassen : Bool) : Bool :=
  haetteEingebrachtWerdenKoennen || (imFreienLagerbar && vorkehrungenUnterlassen)

/-! ## Höhe des Beitrags (§ 105 Abs 2 und 3) -/

/-- Die Umstände, von denen der Hundertsatz abhängt. -/
structure Quotenfall where
  /-- Abs 2 Satz 5: im Umkreis von 50 m von regelmäßig bewohnten Gebäuden oder auf einem zu mindestens 75 % umbauten oder
      umfriedeten Grundstück (Abstände höchstens 20 m). -/
  siedlungsnah : Bool
  /-- Abs 2 Satz 5: der im Jagdpachtvertrag anders vereinbarte Hundertsatz für diese Lage. -/
  pachtvertrag : Option Nat
  /-- Abs 3 Satz 1: gemeinsame Maßnahmen nicht eingehalten oder Mitteilungspflicht nach § 109 Abs 6 verletzt. -/
  bewirtschafterSaeumig : Bool
  /-- Abs 3 Satz 2: die oder der Jagdausübungsberechtigte hält die Vereinbarung oder Verfügung nicht ein oder kirrt ohne
      schriftliche Zustimmung. -/
  jaegerSaeumig : Bool
  deriving DecidableEq, Repr

/-- Der Hundertsatz ohne Abs 3 (§ 105 Abs 2 Satz 4 und 5). -/
def grundsatz (q : Quotenfall) : Nat :=
  if q.siedlungsnah then q.pachtvertrag.getD 50 else 90

/-- § 105 Abs 2 und 3: der Hundertsatz des Wildschadens am Tag `tag`, den die oder der Jagdausübungsberechtigte leistet.
    `none` vor dem 1. Jänner 2018; ebenso, wenn beide
    Seiten säumig sind (das Gesetz regelt das Zusammentreffen nicht) oder wenn die Säumnis des Bewirtschafters auf einen Satz unter 80
    trifft (der Text sagt „reduziert sich … auf 80%“, was einen niedrigeren Satz nicht heben kann). -/
def hundertsatz (tag : Datum) (q : Quotenfall) : Option Nat :=
  if Datum.lt tag beginnQuote then none
  else match q.jaegerSaeumig, q.bewirtschafterSaeumig with
    | true, true => none
    | true, false => some 100
    | false, true => if 80 ≤ grundsatz q then some 80 else none
    | false, false => some (grundsatz q)

/-! ## Höchsthaftungsgrenze (§ 105 Abs 2) -/

/-- § 105 Abs 2 Satz 2 und 3: Jagdgebietsfläche in Hektar mal 30 ist die Grenze in Euro. Eingabe in Ar, Ergebnis in Cent; `none`
    vor dem 1. Jänner 2018. -/
def hoechstgrenzeCent (tag : Datum) (flaecheAr : Nat) : Option Nat :=
  if Datum.lt tag beginnQuote then none else some (flaecheAr * 30)

/-- § 105 Abs 2 letzte Sätze: Der Beitrag `eigen` (Cent) eines Geschädigten, wenn alle Beiträge des Reviers und Jagdjahres
    zusammen `summe` sind: voll bis zur Grenze, sonst anteilig (abgerundet; die Rundung sagt das Gesetz nicht). -/
def aliquot (grenze summe eigen : Nat) : Nat :=
  if summe ≤ grenze then eigen else eigen * grenze / summe

/-! ## Geltendmachung (§ 112) -/

/-- Liegt `tag` noch in der Frist mit dem rechnerischen Ende `ende`? Wochenende und Feiertag nach Art 5 EuFrÜb (**Lesart**: die
    Vorgabe des Zivilrechts in `Grundlagen.Fristende`; das Gesetz nennt keine Regel). § 115 Abs 1 verweist für Verfahren über Ansprüche auf das AVG; ob das die Meldefrist erfasst, ist nicht entschieden (nach § 33 Abs 2 AVG wäre der 24. Dezember kein letzter Tag). -/
def bis (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Höchst- und Verjährungsfrist: Ob ein Ende an einem freien Tag vorrückt, ist offen (**Lesart** mit Gegenlesart). `ja` bis zum
    rechnerischen Ende `ende`, `nein` nach dem verschobenen, dazwischen `offen`. -/
def bisHoechst (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Ende.aus ende.toTag (Fristfunktion.zivilrecht.ende argKalender ende.toTag).spaet).rechtzeitig tag.toTag

/-- § 112 Abs 1: Meldefrist in Tagen. -/
def meldefristTage (wald : Bool) : Nat := if wald then 28 else 14

/-- § 112 Abs 3 Satz 2: Höchstfrist in Monaten ab Eintritt des Schadens. -/
def hoechstfristMonate (wald : Bool) : Nat := if wald then 12 else 6

/-- Die Meldung eines Schadens. -/
structure Meldung where
  /-- Waldschaden. -/
  wald : Bool
  /-- Tag, an dem der Schaden eingetreten ist. -/
  eintritt : Datum
  /-- Tag, an dem er der geschädigten Person bekannt wurde. -/
  bekannt : Datum
  /-- Tag der Geltendmachung. -/
  gemeldet : Datum
  /-- § 112 Abs 1 Satz 1: nachweislich geltend gemacht. -/
  nachweislich : Bool
  /-- § 112 Abs 1 Satz 2: mit Grundstücksnummern, Verursacher und Schadensausmaß. -/
  angaben : Bool
  /-- § 112 Abs 3 Satz 1: durch ein unvorhergesehenes oder unabwendbares Ereignis ohne eigenes Verschulden gehindert. -/
  entschuldigt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 112 Abs 1 und 3: Bleibt der Anspruch trotz des Zeitpunkts der Meldung erhalten? `none` vor dem 1. Mai 2017 und bei
    unmöglichen Daten (bekannt vor Eintritt, gemeldet vor Kenntnis). Nach der Höchstfrist hilft keine Entschuldigung; dazwischen
    entscheidet die nachweisliche Meldung in der Meldefrist oder die Verhinderung. Fehlen nur die Angaben (Abs 1 Satz 2), ist
    ein sonst gewahrter Anspruch `offen`. -/
def gewahrt (m : Meldung) : Option Wertung :=
  if Datum.lt m.eintritt geltungsbeginn || Datum.lt m.bekannt m.eintritt || Datum.lt m.gemeldet m.bekannt then none
  else some <|
    ((bisHoechst (m.eintritt.plusMonate (hoechstfristMonate m.wald)) m.gemeldet).und
      (((Wertung.ofBool m.nachweislich).und (bis (m.bekannt.plusTage (meldefristTage m.wald)) m.gemeldet)).oder m.entschuldigt)).und
      (if m.angaben then .ja else .offen)

/-- § 112 Abs 2 Satz 1: Besteht kein Einvernehmen, ist binnen zwei Wochen ein Schlichtungsorgan zu verständigen. Auch hier erlischt nach § 112 Abs 3 Satz 1 bei Versäumung der Anspruch, außer die Frist wurde unverschuldet versäumt; das prüft die Funktion nicht. -/
def schlichterRechtzeitig (keinEinvernehmenSeit verstaendigt : Datum) : Wertung :=
  bis (keinEinvernehmenSeit.plusTage 14) verstaendigt

/-- § 112 Abs 4 Satz 2: Die Verständigung vor der Ernte muss spätestens eine Woche vor dem voraussichtlichen Erntetag erfolgen
    (rückwärts gerechnet; fällt das Ende auf einen freien Tag, ist offen, ob es vorrückt). Die Folge der Versäumung und die Entschuldigung nach § 112 Abs 3 prüft die Funktion nicht. -/
def ernteanzeigeRechtzeitig (ernte verstaendigt : Datum) : Wertung :=
  if ernte.jahr < 2000 || verstaendigt.jahr < 2000 then .offen
  else (Fristfunktion.rueckwaerts.ende argKalender (ernte.toTag - 7)).rechtzeitig verstaendigt.toTag

/-! ## Sätze -/

/-- Eine verspätete Meldung ohne Entschuldigung wahrt den Anspruch nicht (ausgewiesen: entfaltet die Definition). -/
theorem versaeumte_meldung_ohne_entschuldigung (m : Meldung) (h : Datum.lt m.eintritt geltungsbeginn = false)
    (hb : Datum.lt m.bekannt m.eintritt = false) (hg : Datum.lt m.gemeldet m.bekannt = false)
    (hs : bis (m.bekannt.plusTage (meldefristTage m.wald)) m.gemeldet = .nein) (he : m.entschuldigt = .nein) :
    gewahrt m = some .nein := by
  unfold gewahrt
  simp only [h, hb, hg, hs, he, Bool.false_eq_true, ↓reduceIte, Bool.or_self, Option.some.injEq]
  cases bisHoechst (m.eintritt.plusMonate (hoechstfristMonate m.wald)) m.gemeldet <;> cases m.nachweislich <;>
    cases m.angaben <;> rfl

/-- Nach Ablauf der Höchstfrist ist der Anspruch verloren, auch bei Verhinderung (ausgewiesen: entfaltet die Definition). -/
theorem nach_hoechstfrist_nie (m : Meldung) (h : Datum.lt m.eintritt geltungsbeginn = false)
    (hb : Datum.lt m.bekannt m.eintritt = false) (hg : Datum.lt m.gemeldet m.bekannt = false)
    (hh : bisHoechst (m.eintritt.plusMonate (hoechstfristMonate m.wald)) m.gemeldet = .nein) :
    gewahrt m = some .nein := by
  unfold gewahrt
  simp only [h, hb, hg, hh, Bool.false_eq_true, ↓reduceIte, Bool.or_self, Option.some.injEq]
  cases m.angaben <;> rfl

/-- Die Kürzung erhöht keinen Anspruch. -/
theorem aliquot_le_eigen (grenze summe eigen : Nat) : aliquot grenze summe eigen ≤ eigen := by
  unfold aliquot
  split
  · exact Nat.le_refl _
  · rename_i h
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm summe]
    exact Nat.mul_le_mul_left _ (Nat.le_of_lt (Nat.lt_of_not_le h))

/-- Die Summe der anteiligen Beträge liegt nie über der Grenze mal der Gesamtsumme, geteilt durch die Gesamtsumme. -/
theorem sum_map_div_le (g s : Nat) (l : List Nat) :
    (l.map (fun e => e * g / s)).sum ≤ l.sum * g / s := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    refine Nat.le_trans (Nat.add_le_add_left ih _) ?_
    rcases Nat.eq_zero_or_pos s with rfl | hs
    · simp
    · rw [Nat.le_div_iff_mul_le hs, Nat.add_mul]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)

/-- Alle Zahlungen eines Reviers zusammen übersteigen die Höchsthaftungsgrenze nicht. -/
theorem aliquot_summe_le (grenze : Nat) (beitraege : List Nat) :
    (beitraege.map (aliquot grenze beitraege.sum)).sum ≤ grenze := by
  by_cases h : beitraege.sum ≤ grenze
  · have : beitraege.map (aliquot grenze beitraege.sum) = beitraege := by
      conv => rhs; rw [← List.map_id beitraege]
      apply List.map_congr_left
      intro e _
      simp [aliquot, h]
    rw [this]; exact h
  · have : beitraege.map (aliquot grenze beitraege.sum) = beitraege.map (fun e => e * grenze / beitraege.sum) := by
      apply List.map_congr_left
      intro e _
      simp [aliquot, h]
    rw [this]
    refine Nat.le_trans (sum_map_div_le _ _ _) ?_
    exact Nat.div_le_of_le_mul (Nat.le_refl _)

/-! ## Beispiele -/

/-- Ein Wildschaden am 1. Juni 2026 und die Ausschlüsse des § 105 Abs 1. -/
def musterSchaden : Schaden :=
  { verursacher := .wild, anGrundOderErzeugnissen := true, imJagdgebiet := true, jagdRuht := false, ganzjaehrigGeschont := false }

example :
    haftet ⟨2026, 6, 1⟩ musterSchaden = some true ∧
    haftet ⟨2017, 5, 1⟩ musterSchaden = some true ∧
    haftet ⟨2017, 4, 30⟩ musterSchaden = none ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with ganzjaehrigGeschont := true } = some false ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with jagdRuht := true } = some false ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with imJagdgebiet := false } = some false ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with anGrundOderErzeugnissen := false } = some false ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagdpersonen, ganzjaehrigGeschont := true, jagdRuht := true } = some true := by
  decide

/-- Ortsüblich nur, wenn jedes der fünf Jahre beide Schwellen erreicht: 1 % von 2 000 ha sind 20 ha. -/
example :
    ortsueblich (List.replicate 5 ⟨2001, 200000⟩) = some true ∧
    ortsueblich (List.replicate 5 ⟨2000, 200000⟩) = some false ∧
    ortsueblich (List.replicate 5 ⟨1000, 90000⟩) = some true ∧
    ortsueblich (List.replicate 5 ⟨999, 90000⟩) = some false ∧
    ortsueblich (⟨0, 90000⟩ :: List.replicate 4 ⟨1000, 90000⟩) = some false ∧
    ortsueblich (List.replicate 4 ⟨1000, 90000⟩) = none := by
  decide

/-- Rohertrag über 5 000 Euro je Hektar: Vorkehrungen nötig, außer im Weingarten oder bei ortsüblichem Anbau. -/
example :
    brauchtVorkehrungen false false 500001 false = true ∧ brauchtVorkehrungen false false 500000 false = false ∧
    brauchtVorkehrungen false true 500001 false = false ∧ brauchtVorkehrungen false false 500001 true = false ∧
    brauchtVorkehrungen true false 0 true = true ∧
    kulturErsatz true false = false ∧ kulturErsatz true true = true ∧ kulturErsatz false false = true ∧
    ernteAusschluss true false false = true ∧ ernteAusschluss false true true = true ∧
    ernteAusschluss false false true = false ∧ ernteAusschluss false true false = false := by
  decide

/-- Die Einfriedung: 200 cm; die alten 120 cm nur für Zäune vom 1. Mai 2017 und bis Anfang 2023. -/
example :
    einfriedungGenuegt ⟨2026, 6, 1⟩ true 200 false = some .ja ∧ einfriedungGenuegt ⟨2026, 6, 1⟩ true 199 true = some .nein ∧
    einfriedungGenuegt ⟨2026, 6, 1⟩ false 200 true = some .nein ∧ einfriedungGenuegt ⟨2022, 12, 31⟩ true 120 true = some .ja ∧
    einfriedungGenuegt ⟨2023, 1, 1⟩ true 120 true = some .offen ∧ einfriedungGenuegt ⟨2023, 1, 2⟩ true 120 true = some .nein ∧
    einfriedungGenuegt ⟨2022, 12, 31⟩ true 119 true = some .nein ∧ einfriedungGenuegt ⟨2022, 12, 31⟩ true 120 false = some .nein ∧
    einfriedungGenuegt ⟨2017, 4, 30⟩ true 200 true = none := by
  decide

/-- Die Hundertsätze. -/
def musterQuote : Quotenfall := { siedlungsnah := false, pachtvertrag := none, bewirtschafterSaeumig := false, jaegerSaeumig := false }

example :
    hundertsatz ⟨2026, 6, 1⟩ musterQuote = some 90 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with siedlungsnah := true } = some 50 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with siedlungsnah := true, pachtvertrag := some 70 } = some 70 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with pachtvertrag := some 70 } = some 90 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with bewirtschafterSaeumig := true } = some 80 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with siedlungsnah := true, bewirtschafterSaeumig := true } = none ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with siedlungsnah := true, pachtvertrag := some 80, bewirtschafterSaeumig := true } = some 80 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with jaegerSaeumig := true } = some 100 ∧
    hundertsatz ⟨2026, 6, 1⟩ { musterQuote with jaegerSaeumig := true, bewirtschafterSaeumig := true } = none ∧
    hundertsatz ⟨2018, 1, 1⟩ musterQuote = some 90 ∧ hundertsatz ⟨2017, 12, 31⟩ musterQuote = none := by
  decide

/-- 500 ha Jagdgebiet: 15 000 Euro Grenze. Zwei Beiträge zu je 10 000 Euro werden auf je 7 500 Euro gekürzt. -/
example :
    hoechstgrenzeCent ⟨2026, 6, 1⟩ 50000 = some 1500000 ∧ hoechstgrenzeCent ⟨2017, 12, 31⟩ 50000 = none ∧
    aliquot 1500000 2000000 1000000 = 750000 ∧
    aliquot 1500000 1500000 1000000 = 1000000 ∧
    aliquot 1500000 1500001 1000000 = 999999 ∧
    ([1000000, 1000000].map (aliquot 1500000 [1000000, 1000000].sum)).sum = 1500000 := by
  decide

/-- Anwendung von `aliquot_summe_le` und `aliquot_le_eigen` auf drei Ansprüche. -/
example : ([900000, 800000, 1].map (aliquot 1500000 [900000, 800000, 1].sum)).sum ≤ 1500000 := aliquot_summe_le _ _
example : aliquot 1500000 2000000 1000000 ≤ 1000000 := aliquot_le_eigen _ _ _

/-- Feldschaden, eingetreten und bekannt am Montag, 1. Juni 2026: Die zwei Wochen enden am Montag, 15. Juni. -/
def musterMeldung : Meldung :=
  { wald := false, eintritt := ⟨2026, 6, 1⟩, bekannt := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 15⟩, nachweislich := true,
    angaben := true, entschuldigt := .nein }

example :
    gewahrt musterMeldung = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩ } = some .nein ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩, entschuldigt := .ja } = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩, entschuldigt := .offen } = some .offen ∧
    gewahrt { musterMeldung with wald := true, gemeldet := ⟨2026, 6, 29⟩ } = some .ja ∧
    gewahrt { musterMeldung with wald := true, gemeldet := ⟨2026, 6, 30⟩ } = some .nein ∧
    gewahrt { musterMeldung with angaben := false } = some .offen ∧
    gewahrt { musterMeldung with nachweislich := false } = some .nein ∧
    gewahrt { musterMeldung with nachweislich := false, entschuldigt := .offen } = some .offen ∧
    gewahrt { musterMeldung with nachweislich := false, angaben := false } = some .nein ∧
    gewahrt { musterMeldung with angaben := false, gemeldet := ⟨2026, 6, 16⟩ } = some .nein ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 1⟩ } = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 5, 31⟩ } = none ∧
    gewahrt { musterMeldung with bekannt := ⟨2026, 5, 31⟩ } = none ∧
    gewahrt { musterMeldung with eintritt := ⟨2017, 4, 30⟩ } = none := by
  decide +kernel

/-- Die Höchstfrist: erst im Dezember bekannt geworden. Sechs Monate nach dem 1. Juni 2026 enden am Dienstag, 1. Dezember. -/
def spaeteKenntnis : Meldung :=
  { musterMeldung with bekannt := ⟨2026, 11, 30⟩, gemeldet := ⟨2026, 12, 1⟩ }

example :
    gewahrt spaeteKenntnis = some .ja ∧
    gewahrt { spaeteKenntnis with gemeldet := ⟨2026, 12, 2⟩, entschuldigt := .ja } = some .nein := by
  decide +kernel

/-- Anwendung der beiden Fristsätze. -/
example : gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩ } = some .nein :=
  versaeumte_meldung_ohne_entschuldigung _ (by decide) (by decide) (by decide) (by decide +kernel) rfl
example : gewahrt { spaeteKenntnis with gemeldet := ⟨2026, 12, 2⟩, entschuldigt := .ja } = some .nein :=
  nach_hoechstfrist_nie _ (by decide) (by decide) (by decide) (by decide +kernel)

/-- Schaden am Freitag, 29. Mai 2026: Sechs Monate enden am Sonntag, 29. November; ob bis Montag, 30. November, ist offen. -/
example :
    gewahrt { musterMeldung with eintritt := ⟨2026, 5, 29⟩, bekannt := ⟨2026, 11, 29⟩, gemeldet := ⟨2026, 11, 30⟩ } = some .offen := by
  decide +kernel

/-- Schlichter binnen zwei Wochen; Ernte am 20. September 2026: Die Woche davor endet rechnerisch am Sonntag, 13. September. -/
example :
    schlichterRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 29⟩ = .ja ∧ schlichterRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 30⟩ = .nein ∧
    ernteanzeigeRechtzeitig ⟨2026, 9, 20⟩ ⟨2026, 9, 12⟩ = .ja ∧
    ernteanzeigeRechtzeitig ⟨2026, 9, 20⟩ ⟨2026, 9, 13⟩ = .offen ∧
    ernteanzeigeRechtzeitig ⟨2026, 9, 20⟩ ⟨2026, 9, 14⟩ = .nein := by
  decide +kernel

end AustrianLawLean.BgldJagdG.Wildschaden
