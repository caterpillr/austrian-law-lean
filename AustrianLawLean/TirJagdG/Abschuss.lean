import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Jagdgesetz 2004: Abschussplan, Meldungen und Vorlage (§§ 37, 37a, 37b, 37c, 38, 39)

Fassung: RIS, Landesrecht Tirol, Tiroler Jagdgesetz 2004, Gesetzesnummer 10000088. Dokumentnummern: § 37 (`LTI40047632`, seit 1. 7. 2022),
§ 37a (`LTI40051035`), § 37b (`LTI40051036`), § 37c (`LTI40051037`), § 38 (`LTI40051038`), § 39 (`LTI40051039`), alle seit 20. 8. 2024,
§ 70 (`LTI40053961`, seit 1. 4. 2026).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 37a Abs 1 (Satz 1):** „Der Abschuss von Schalenwild – mit Ausnahme von Schwarzwild – und von Murmeltieren darf nur im Rahmen eines
  Abschussplanes erfolgen.“
* **§ 37a Abs 8 (Satz 1):** „bis zum 7. April eines jeden Jagdjahres in elektronischer Form zu übermitteln oder in Formblätter einzutragen
  und vorzulegen.“
* **§ 37b Abs 1 (Auszug):** „c) der Abschussplan hinsichtlich der weiblichen Stücke sowie der Kälber bzw. der Kitze des Rot- bzw. des
  Rehwildes in den vorangegangenen drei Jagdjahren erfüllt worden ist.“
* **§ 37b Abs 1a (Auszug):** „dass die Freigabe von trophäentragenden Wildstücken bei diesen beiden Wildarten jeweils um die mittlere
  jährliche Nichterfüllungsquote der vorangegangenen drei Jagdjahre der betroffenen Wildart reduziert werden kann.“
* **§ 37b Abs 4 (Auszug):** „Die Abschüsse von trophäentragenden Wildstücken der betroffenen Wildart sind mindestens um 20 v.H. reduziert“
* **§ 37b Abs 8:** „Der Jagdausübungsberechtigte hat der Bezirksverwaltungsbehörde jeden Abschuss binnen zehn Tagen zu melden.“
* **§ 37c Abs 1 (Auszug):** „Wird binnen zwei Wochen der angezeigte Abschuss nicht untersagt oder stimmt die Bezirksverwaltungsbehörde
  diesem ausdrücklich zu, so darf er vorgenommen werden.“
* **§ 39 Abs 5:** „auf den Abschussplan des laufenden Jagdjahres ist es nur dann anzurechnen, wenn der Abschussplan am Ende des Jagdjahres
  nicht erfüllt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 37a bis 39 gelten in dieser Fassung seit 20. August 2024, § 70 seit 1. April 2026. Die Funktionen mit Datum geben davor `none`; frühere
Fassungen sind nicht gelesen. Für die Jagdjahre 2020/21 bis 2023/24 konnte die mündliche Verhandlung unterbleiben (§§ 37 Abs 5, 37b
Abs 10): liegt alles vor der gelesenen Fassung.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (VwGH, Rechtssätze): „JagdG Tir 2004 §37a“ (1 Treffer), „§37b“ (0).
* **VwGH Ra 2019/03/0126** (28. 1. 2020, ECLI:AT:VWGH:2020:RA2019030126.L01): Übertretungen des § 37a Abs 1 sind »Ungehorsamsdelikte iSd
  § 5 Abs. 1 zweiter Satz VStG«. Quelle zum Verschulden; das Modell prüft das Verschulden nicht. Die Entscheidung erging zur Fassung vor
  der Novelle 2024.

## Befunde

* **Ein nicht erfüllter Plan bei Rot- oder Rehwild in den letzten drei Jahren führt nur zur Kürzung, nicht zur Versagung
  (`nur_nichterfuellung`).**
* **Von Amts wegen: mindestens 20 Prozent weniger trophäentragende Stücke (`amtswegig_grenze`).**

## Nicht modelliert

* Die Reihenfolge der Kürzung (§ 37b Abs 1a und 4: von den hochwertigsten Klassen abwärts).
* Die Fotodokumentation als Ersatz der Grünvorlage (§ 38 Abs 3 und 4).
* Die Inhalte des Plans (§ 37a Abs 2 bis 5), die Abfolge und gemeinsame Erfüllung (§ 37a Abs 7, § 37b Abs 6 und 7), die Verordnungen nach
  § 37c Abs 2 und § 38 Abs 3 und 4, die Besonderheiten der Hühnervögel (§ 38a), die Wertung, ob der Plan den angemessenen Wildbestand
  gewährleistet (Eingabe), die Vorbesprechung nach § 37 außer der Frist, § 39 Abs 3 und 4.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000088/p37a/abs1/satz2: Ziele, nach denen der Plan zu erstellen ist; Wertung der Planung, nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs1/satz3: Kurzfristige Abweichung vom Geschlechterverhältnis; Wertung der Planung, nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs8/satz2: Pflicht des Hegemeisters zur Stellungnahme; nur ihr Inhalt geht als Eingabe ‚keineBedenken‘ ein.
* @nicht-modelliert 10000088/p37b/abs1a/satz2: Reihenfolge der Reduktion von den hochwertigsten Klassen abwärts; nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs2/satz2: Ladung zur mündlichen Verhandlung; Verfahren, nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs2/satz3: Beiziehung von Sachverständigen; Verfahren, nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs4/satz4: Reihenfolge der Reduktion von den hochwertigsten Klassen abwärts; nicht formalisiert.
* @nicht-modelliert 10000088/p38/abs3/satz2: Eintragung in die Vorlageliste; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p38/abs3/satz3-5: Verordnung über Art und Frist der Vorlage und Fotodokumentation; nicht formalisiert.
* @nicht-modelliert 10000088/p39/abs1/satz2: Unverzügliche Meldung und Eintragung des Abschusses kümmernden oder kranken Wildes; nicht formalisiert.
* @nicht-modelliert 10000088/p39/abs1/satz3: Vorlage des Wildstücks beim Hegemeister; nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs2: Grundlagen, Zeitraum und Gebiet des Abschussplans; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs3: Bemessung des Abschusses nach angemessenem Wildbestand und Vorjahren; Wertung der Planung, in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs4: Pflichtangaben im Abschussplan für Schalenwild; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs5: Pflichtangaben im Abschussplan für Murmeltiere; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37a/abs6: Die geplante Anzahl ist zu erfüllen; die Erfüllung ist bei den Funktionen dieses Moduls Eingabe.
* @nicht-modelliert 10000088/p37a/abs7: Folgen erheblicher Nichterfüllung bei weiblichen Stücken und Jungwild; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs5: Festsetzung des Abschussplans durch die Behörde; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs6: Anordnungen zur Sicherstellung der Erfüllung samt gemeinsamer Anrechnung; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs7: Bewilligung für zusammenhängende Jagdgebiete; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p37b/abs9: Form der Übermittlung und Formblätter; keine Rechtsfolge in den Funktionen dieses Moduls.
* @nicht-modelliert 10000088/p37b/abs10: Sonderregel für die Jagdjahre 2020/21 bis 2023/24; diese liegen vor der gelesenen Fassung, nicht formalisiert.
* @nicht-modelliert 10000088/p37c/abs2: Einstellung oder Einschränkung des Abschusses durch Verordnung; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p38/abs2: Überprüfung der Einhaltung des Abschussplans anhand der Trophäen; Aufgabe der Behörde, nicht formalisiert.
* @nicht-modelliert 10000088/p38/abs4/satz2-6: Geltungsgebiet, Vorlageliste, Inhalt der Verordnung und Fotodokumentation; nicht formalisiert.
* @nicht-modelliert 10000088/p38/abs5: Kundmachung der Verordnungen im Mitteilungsblatt ohne Einfluss auf die Wirksamkeit; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p39/abs2: Meldung und Dokumentation von Fallwild; die Meldefrist ist unverzüglich, in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p39/abs3: Vorlage von Fallwild der Arten des Anhangs IV der Habitat-Richtlinie; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p39/abs4: Form der Meldungen und Verordnung darüber; keine Rechtsfolge in den Funktionen dieses Moduls.
-/

-- Modultabelle: §§ 37 bis 39 Tiroler Jagdgesetz 2004: Vorlage bis 7. April, Genehmigung und amtswegige Festsetzung, Meldung in zehn Tagen, Zusatzabschuss nach zwei Wochen, Trophäenvorlage, Fallwild | `nur_nichterfuellung`, `amtswegig_grenze`, `zusatz_grenze_tirol`

namespace AustrianLawLean.TirJagdG.Abschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der gelesenen Fassung der §§ 37a bis 39. -/
def giltAb : Datum := ⟨2024, 8, 20⟩

/-- Wild, soweit die §§ 37a bis 39 unterscheiden. **Lesart:** Schalenwild sind Rot-, Reh-, Gams-, Stein-, Muffel-, Dam-, Sika-, Elch-
    und Schwarzwild; die Anlage, die die Arten nennt, ist nicht gelesen. -/
inductive Art where
  | rot | reh | gams | stein | muffel | schwarz | schalenSonst | murmel | sonstiges
  deriving DecidableEq, Repr

/-- § 37a Abs 1 Satz 1: Braucht der Abschuss einen Abschussplan? Schalenwild außer Schwarzwild, und Murmeltiere.
    @key 10000088/p37a/abs1/satz1 -/
def planpflichtig : Art → Bool
  | .schwarz | .sonstiges => false
  | _ => true

/-- Schalenwild (siehe `Art`). -/
def schalenwild : Art → Bool
  | .murmel | .sonstiges => false
  | _ => true

/-- § 37a Abs 8 Satz 1: Vorlage des Plans bis 7. April des Jagdjahres, das am 1. April `jahr` beginnt (§ 2 Abs 9). Verschiebung am
    freien Tag offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb (**Lesart**). `none` vor dem Jagdjahr 2025/26.
    @key 10000088/p37a/abs8/satz1 -/
def planRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2025 then none else some (rechtzeitigAvgOderArt5 ⟨jahr, 4, 7⟩ tag)

/-- § 37 Abs 1: Jagdjahrvorbesprechung bis 31. März (letzter Tag ohne Verschiebung: eine Pflicht der Behörde, **Lesart**). -/
def vorbesprechungRechtzeitig (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none else some (Datum.le tag ⟨tag.jahr, 3, 31⟩)

/-- § 37b Abs 1 bis 4: Ausgang. -/
inductive Entscheidung where
  /-- Abs 1 oder Abs 3: genehmigen. -/
  | genehmigen
  /-- Abs 1a: genehmigen, Freigabe der Trophäenträger kann reduziert werden. -/
  | genehmigenMitKuerzung
  /-- Abs 4: von Amts wegen festsetzen. -/
  | vonAmtsWegen
  /-- Abs 2: Zweifel an der Gewährleistung, mündliche Verhandlung. -/
  | verhandlung
  /-- Vom Text nicht entschieden: Bedenken der Hegemeisterin oder des Hegemeisters ohne Verhandlung; nach der Verhandlung weiter
      zweifelhafte Gewährleistung; oder nach der Verhandlung nicht erfüllte Vorjahre (ob Abs 3 die Kürzung des Abs 1a mitnimmt).
      Zu den Bedenken: Abs 4 Satz 1 setzt „außer in den Fällen des Abs. 1 […] und des Abs. 3“ von Amts wegen fest, und bei Bedenken
      fehlt Abs 1 lit b. Abs 3 lässt aber schon genügen, dass „der vom Jagdausübungsberechtigten ursprünglich vorgelegte Abschussplan“
      den Wildbestand gewährleistet; ob er ohne mündliche Verhandlung greift, sagt der Text nicht (**Lesart**: offen zwischen Festsetzung von Amts wegen und Genehmigung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 37b Abs 1 bis 4: `gewaehrleistet` (lit a: angemessener Wildbestand), `keineBedenken` (lit b: Hegemeister), `dreiJahreErfuellt`
    (lit c: weibliche Stücke, Kälber und Kitze von Rot- und Rehwild), `verhandelt` (die mündliche Verhandlung hat stattgefunden).
    Ohne Vorlage ist von Amts wegen festzusetzen. **Lesart:** Der Zweifel nach Abs 2 ist `gewaehrleistet = .offen`.
    @key 10000088/p37b/abs1
    @key 10000088/p37b/abs1a/satz1
    @key 10000088/p37b/abs2/satz1
    @key 10000088/p37b/abs3
    @key 10000088/p37b/abs4/satz1
    @key 10000088/p37b/abs4/satz2 -/
def entscheidung (vorgelegt : Bool) (gewaehrleistet : Wertung) (keineBedenken dreiJahreErfuellt verhandelt : Bool) : Entscheidung :=
  if !vorgelegt then .vonAmtsWegen
  else match gewaehrleistet with
    | .nein => .vonAmtsWegen
    | .offen => if verhandelt then .offen else .verhandlung
    | .ja =>
      if verhandelt then (if dreiJahreErfuellt then .genehmigen else .offen)
      else if keineBedenken then (if dreiJahreErfuellt then .genehmigen else .genehmigenMitKuerzung)
      else .offen

/-- § 37b Abs 4 Satz 3: Zulässige Festsetzung `f` der trophäentragenden Stücke gegenüber `basis` Stück: mindestens um 20 v.H. reduziert.
    **Lesart:** Bezugsgröße ist die Zahl, die ohne die Kürzung festzusetzen wäre.
    @key 10000088/p37b/abs4/satz3 -/
def amtswegigZulaessig (basis f : Nat) : Bool := decide (5 * f ≤ 4 * basis)

/-- Nichterfüllungsquote eines Jagdjahres: nicht erfüllter Anteil des Solls; ohne Soll null. -/
def quote (soll ist : Nat) : Rat := if soll = 0 then 0 else ((soll - ist : Nat) : Rat) / soll

/-- § 37b Abs 1a: Mittlere jährliche Nichterfüllungsquote der drei Vorjahre, je `(soll, ist)`. -/
def mittlereQuote (a b c : Nat × Nat) : Rat := (quote a.1 a.2 + quote b.1 b.2 + quote c.1 c.2) / 3

/-- § 37b Abs 8: Meldung des Abschusses binnen zehn Tagen; Verschiebung am freien Tag offen (**Lesart**).
    @key 10000088/p37b/abs8 -/
def meldungRechtzeitig (abschuss tag : Datum) : Option Wertung :=
  if Datum.lt abschuss giltAb then none else some (rechtzeitigAvgOderArt5 (abschuss.plusTage 10) tag)

/-- § 37c Abs 1: Entscheidung der Behörde über die Anzeige eines zusätzlichen Abschusses. -/
inductive Antwort where
  | keine
  | zugestimmt
  | untersagt (am : Datum)
  deriving DecidableEq, Repr

/-- § 37c Abs 1: Darf der Abschuss weiblicher Stücke, Kälber oder Kitze des Rot- oder Rehwildes über den erfüllten Plan hinaus am Tag
    `am` vorgenommen werden, wenn die Unterlagen am Tag `vollstaendig` vollständig vorlagen? Zustimmung: ja; rechtzeitig untersagt: nein;
    sonst erst nach Ablauf der zwei Wochen (bei freiem letztem Tag offen, **Lesart**). Liegt am Tag `am` schon ein verspäteter Bescheid
    vor, ist das Ergebnis `offen`: Nach Abs 1 Satz 4 darf geschossen werden, der Bescheid ist aber bis zu seiner Aufhebung wirksam
    (**Lesart**). `none` vor der gelesenen Fassung und wenn `am` oder der Bescheid vor den vollständigen Unterlagen liegen.
    @key 10000088/p37c/abs1 -/
def zusatzabschussDarf (vollstaendig am : Datum) (antwort : Antwort) : Option Wertung :=
  if Datum.lt vollstaendig giltAb || Datum.lt am vollstaendig then none
  else
    let ende := vollstaendig.plusTage 14
    let abgelaufen := nicht (rechtzeitigMitOderOhneVerschiebung ende am)
    match antwort with
    | .zugestimmt => some ja
    | .untersagt v =>
        if Datum.lt v vollstaendig then none
        else some <| match rechtzeitigMitOderOhneVerschiebung ende v with
          | .nein => if Datum.le v am then offen else abgelaufen
          | r => und (nicht r) abgelaufen
    | .keine => some abgelaufen

/-- § 38 Abs 1: Trophäen, die bei der Pflichttrophäenschau vorzulegen sind. `alter` in vollendeten Jahren, `maennlich`.
    **Lesart:** „ein- und mehrjährig“ ist ab einem Jahr, „mehrjährig“ ab zwei Jahren.
    @key 10000088/p38/abs1/satz1
    @key 10000088/p38/abs1/lita
    @key 10000088/p38/abs1/litb
    @key 10000088/p38/abs1/litc
    @key 10000088/p38/abs1/litd -/
def trophaeVorzulegen (art : Art) (maennlich : Bool) (alter : Nat) : Bool :=
  match art with
  | .gams | .stein => decide (1 ≤ alter)
  | .muffel | .reh => maennlich && decide (1 ≤ alter)
  | .rot => maennlich && decide (2 ≤ alter)
  | _ => false

/-- § 38 Abs 1 Satz 2: Bei Reh- und Rotwild auch der linke Unterkieferast.
    @key 10000088/p38/abs1/s1 -/
def unterkieferVorzulegen (art : Art) (maennlich : Bool) (alter : Nat) : Bool :=
  trophaeVorzulegen art maennlich alter && (art = .reh || art = .rot)

/-- § 38 Abs 3 Satz 1 und Abs 4 Satz 1: Ist das Stück zur Grünvorlage zu bringen? Rotwild, das nicht zur Trophäenschau muss: ja.
    Anderes Schalenwild, das nicht zur Trophäenschau muss, nur, wenn die Bezirksverwaltungsbehörde das durch Verordnung bestimmt hat
    (`angeordnet`, für die Klasse des Stücks; unbekannt: `offen`). Die Fotodokumentation als Ersatz ist nicht abgebildet.
    @key 10000088/p38/abs3/satz1
    @key 10000088/p38/abs4/satz1 -/
def gruenvorlage (art : Art) (maennlich : Bool) (alter : Nat) (angeordnet : Option Bool) : Wertung :=
  if trophaeVorzulegen art maennlich alter || !schalenwild art then nein
  else if art = .rot then ja
  else match angeordnet with
    | none => offen
    | some a => ofBool a

/-- § 39 Abs 5: Wird Fallwild (oder kümmerndes und krankes Wild) auf den Plan des laufenden Jagdjahres angerechnet? Nur, wenn der Plan am
    Ende nicht erfüllt ist. Für die Wildbestandsmeldung des folgenden Jahres zählt es immer.
    @key 10000088/p39/abs5 -/
def aufLaufendenPlan (planAmEndeErfuellt : Bool) : Bool := !planAmEndeErfuellt


/-- § 70 Abs 1 Z 13 und Abs 2 Z 13 und 15: Höchststrafe in Euro. -/
inductive Uebertretung where
  /-- Abs 1 Z 13: gegen den Abschussplan (§§ 37a, 37b). -/
  | gegenPlan
  /-- Abs 2 Z 13: Plan nicht vorgelegt. -/
  | planNichtVorgelegt
  /-- Abs 2 Z 15: Abschuss nicht gemeldet (§ 37b Abs 8). -/
  | nichtGemeldet
  deriving DecidableEq, Repr

/-- § 70 Abs 1 und 2: Höchstbetrag in Euro. `none` vor dem 1. April 2026 (frühere Fassung nicht gelesen). -/
def hoechststrafeEuro (tattag : Datum) : Uebertretung → Option Nat
  | .gegenPlan => if Datum.lt tattag ⟨2026, 4, 1⟩ then none else some 6000
  | _ => if Datum.lt tattag ⟨2026, 4, 1⟩ then none else some 2000

/-! ## Sätze -/

/-- Schwarzwild braucht keinen Plan, Rehwild und Murmeltiere schon. -/
theorem schwarzwild_ohne_plan :
    planpflichtig .schwarz = false ∧ planpflichtig .reh = true ∧ planpflichtig .murmel = true := by decide

/-- Der 7. April 2026 ist ein Dienstag: Vorlage bis dahin rechtzeitig, am 8. nicht. -/
theorem vorlage_grenze_tirol :
    planRechtzeitig 2026 ⟨2026, 4, 7⟩ = some ja ∧ planRechtzeitig 2026 ⟨2026, 4, 8⟩ = some nein ∧
    planRechtzeitig 2024 ⟨2024, 4, 1⟩ = none := by decide +kernel

example : vorbesprechungRechtzeitig ⟨2027, 3, 31⟩ = some true := by decide +kernel
example : vorbesprechungRechtzeitig ⟨2027, 4, 1⟩ = some false := by decide +kernel

/-- Ohne Vorlage oder bei fehlender Gewährleistung wird von Amts wegen festgesetzt, gleich was sonst gilt. -/
theorem ohne_gewaehrleistung_amtswegig (b c d : Bool) (w : Wertung) :
    entscheidung false w b c d = .vonAmtsWegen ∧ entscheidung true nein b c d = .vonAmtsWegen := by
  simp [entscheidung]

/-- Fehlt ohne Verhandlung nur die Erfüllung der Vorjahre, wird mit Kürzung genehmigt. -/
theorem nur_nichterfuellung : entscheidung true ja true false false = .genehmigenMitKuerzung := by decide

example : entscheidung true ja true true false = .genehmigen := by decide
example : entscheidung true ja false true false = .offen := by decide
example : entscheidung true ja false true true = .genehmigen := by decide
example : entscheidung true ja true false true = .offen := by decide
example : entscheidung true ja false false true = .offen := by decide
example : entscheidung true offen true true true = .offen := by decide
example : entscheidung true offen true true false = .verhandlung := by decide

/-- 20 Prozent: bei zehn Stück höchstens acht, bei sieben höchstens fünf (abgerundet). -/
theorem amtswegig_grenze :
    amtswegigZulaessig 10 8 = true ∧ amtswegigZulaessig 10 9 = false ∧ amtswegigZulaessig 7 5 = true ∧
    amtswegigZulaessig 7 6 = false := by decide

/-- Mehr als die Basis ist nie zulässig. -/
theorem amtswegig_nie_mehr (b f : Nat) (h : amtswegigZulaessig b f = true) : f ≤ b := by
  simp [amtswegigZulaessig] at h
  omega

example : (8 : Nat) ≤ 10 := amtswegig_nie_mehr 10 8 (by decide)
example : mittlereQuote (10, 7) (10, 9) (10, 8) = 1 / 5 := by decide +kernel
example : quote 0 0 = 0 := by decide +kernel
example : quote 10 12 = 0 := by decide +kernel

example : meldungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 12⟩ = some ja := by decide +kernel
example : meldungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 13⟩ = some nein := by decide +kernel
example : meldungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 15⟩ = some ja := by decide +kernel
example : meldungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 16⟩ = some nein := by decide +kernel

/-- Ohne Antwort darf erst nach Ablauf der zwei Wochen geschossen werden. -/
theorem zusatz_grenze_tirol :
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ .keine = some nein ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ .keine = some ja ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ .zugestimmt = some ja ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 11, 2⟩ (.untersagt ⟨2026, 10, 14⟩) = some nein := by decide +kernel

/-- Ein Bescheid vom 20. Oktober kommt zu spät: Am 19. durfte geschossen werden, ab dem 20. ist es offen. Vor den Unterlagen gibt es
    keine Antwort. -/
theorem verspaetet_untersagt_abschuss :
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 19⟩ (.untersagt ⟨2026, 10, 20⟩) = some ja ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 20⟩ (.untersagt ⟨2026, 10, 20⟩) = some offen ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ .zugestimmt = none ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 20⟩ (.untersagt ⟨2026, 9, 30⟩) = none := by decide +kernel

/-- Weibliches Rotwild muss nie zur Trophäenschau, sondern zur Grünvorlage, mit oder ohne Verordnung. -/
theorem weiblich_gruenvorlage (alter : Nat) (v : Option Bool) :
    trophaeVorzulegen .rot false alter = false ∧ gruenvorlage .rot false alter v = ja := by
  simp [trophaeVorzulegen, gruenvorlage, schalenwild]

/-- Eine Rehgeiß braucht die Grünvorlage nur, wenn eine Verordnung sie anordnet. -/
theorem rehgeiss_nur_mit_verordnung :
    gruenvorlage .reh false 3 (some true) = ja ∧ gruenvorlage .reh false 3 (some false) = nein ∧
    gruenvorlage .reh false 3 none = offen ∧ gruenvorlage .murmel false 3 (some true) = nein := by decide

/-- Ein einjähriger Hirsch geht zur Grünvorlage, ein zweijähriger zur Trophäenschau. -/
theorem hirsch_grenze :
    trophaeVorzulegen .rot true 1 = false ∧ gruenvorlage .rot true 1 none = ja ∧ trophaeVorzulegen .rot true 2 = true ∧
    unterkieferVorzulegen .rot true 2 = true ∧ unterkieferVorzulegen .gams true 2 = false := by decide

example : trophaeVorzulegen .gams false 1 = true := by decide
example : trophaeVorzulegen .reh false 3 = false := by decide

/-- Ausgewiesen (entfaltet nur die Definition): Fallwild zählt nur bei nicht erfülltem Plan im laufenden Jahr. -/
theorem fallwild_laufend : aufLaufendenPlan true = false ∧ aufLaufendenPlan false = true := by decide

example : hoechststrafeEuro ⟨2026, 5, 1⟩ .gegenPlan = some 6000 := by decide +kernel
example : hoechststrafeEuro ⟨2026, 3, 31⟩ .gegenPlan = none := by decide +kernel
example : hoechststrafeEuro ⟨2026, 5, 1⟩ .nichtGemeldet = some 2000 := by decide +kernel

/-- Randtage: Zustimmung am Tag der Unterlagen, auch am ersten Geltungstag; Untersagung am selben Tag. -/
example : zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ .zugestimmt = some ja ∧
    zusatzabschussDarf ⟨2024, 8, 20⟩ ⟨2024, 8, 20⟩ .zugestimmt = some ja ∧
    zusatzabschussDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ (.untersagt ⟨2026, 10, 1⟩) = some nein := by decide +kernel

end AustrianLawLean.TirJagdG.Abschuss
