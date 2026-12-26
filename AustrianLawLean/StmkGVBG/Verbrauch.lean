import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StmkGVBG.Urlaub

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Verbrauch, Kürzung und Erkrankung beim Erholungsurlaub

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
26. Dezember 2026.

**§ 26 Abs 4 GVBG (LST40027513, in Kraft seit 1. März 2015):** „Fallen in ein Kalenderjahr Zeiten“ eines Karenzurlaubes oder
einer Karenz, einer Außerdienststellung, „einer Dienstfreistellung gemäß § 30c“ oder einer ungerechtfertigten Abwesenheit,
„gebührt der Erholungsurlaub, soweit er noch nicht verbraucht worden ist, in dem Ausmaß, das dem um die Dauer dieser Zeit
verkürzten Kalenderjahr entspricht.“ Satz 2: Wurde vor Antritt einer Dienstfreistellung nach Z 1 bis 3 mehr als der aliquote
Anspruch verbraucht, „so ist der Erholungsurlaub, für den nach Antritt des Dienstes nach der Dienstfreistellung ein Anspruch
erworben wurde, um das Ausmaß des Mehrverbrauches zu kürzen.“ Abs 6: Teile von Stunden „sind diese auf ganze Stunden
aufzurunden.“

**§ 26e GVBG (LST40027518, Abs 1 und 2 in Kraft seit 1. März 2015; Abs 3 entfallen):** Abs 1 Satz 2: „Soweit nicht zwingende
dienstliche Gründe entgegenstehen, hat die/der Vertragsbedienstete Anspruch, die Hälfte des Urlaubes ungeteilt zu
verbrauchen.“ Abs 2: „In den ersten sechs Monaten des Dienstverhältnisses darf der Verbrauch des Erholungsurlaubes ein
Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht übersteigen.“

**§ 26f GVBG (LST40027519, in Kraft seit 1. Jänner 1977):** „Dem Vertragsbediensteten kann bei Vorliegen besonders
berücksichtigungswürdiger Umstände auf seinen Antrag der Verbrauch des ganzen oder eines Teiles des im nächsten
Kalenderjahr gebührenden Erholungsurlaubes gewährt werden.“

**§ 26g GVBG (LST40027520, in Kraft seit 1. März 2015).** Abs 1: Erkrankt die oder der Bedienstete im Urlaub „ohne dies
vorsätzlich oder grob fahrlässig herbeigeführt zu haben, so sind, wenn die Erkrankung länger als drei Kalendertage gedauert
hat, so viele Stunden auf das Urlaubsausmaß nicht anzurechnen“, wie nach dem Dienstplan Dienst zu versehen gewesen wäre.
Abs 2: „Bei Erkrankung im Ausland ist Abs. 1 nur dann anzuwenden, wenn eine stationäre oder ambulante Behandlung in einer
Krankenanstalt durchgeführt wurde.“ Abs 3: keine Anwendung bei einer dem Erholungszweck widersprechenden Erwerbstätigkeit,
„wenn die Erkrankung mit dieser Erwerbstätigkeit im ursächlichen Zusammenhang steht.“ Abs 4: Mitteilung nach dreitägiger
Krankheitsdauer unverzüglich, bei nicht zu vertretender Verhinderung nachgeholt; ärztliches Zeugnis „ohne schuldhafte
Verzögerung“ beim Wiederantritt; sonst hat Abs 1 keine Anwendung. Abs 6: Abs 1 bis 5 gelten auch bei Dienstunfähigkeit
infolge eines Unfalles. Abs 7: „Die Abs. 1 und 4 gelten auch für die notwendige Pflege eines Angehörigen gemäß § 30b Abs. 2
und 4 während des Erholungsurlaubes“.

**§ 30b Abs 7 GVBG (LST40030908):** „Die Dauer einer Urlaubsunterbrechung gemäß § 26g Abs. 7 ist auf das nach Abs. 3 und 4
jeweils in Betracht kommende Ausmaß anzurechnen.“

**§ 26i Abs 2 GVBG (LST40027522, in Kraft seit 1. März 2015):** Wer wegen einer abändernden dienstlichen Verfügung den Urlaub
nicht antreten kann oder zurückberufen wird, dem „sind ihr/ihm die hiedurch entstandenen unvermeidlichen Mehrauslagen zu
ersetzen, soweit sie nicht gemäß § 15 des Landes-Reisegebührengesetzes“ zu ersetzen sind; das umfasst die Mehrauslagen für
die im gemeinsamen Haushalt lebenden nahen Angehörigen, „wenn ihnen ein Urlaubsantritt oder eine Fortsetzung des Urlaubes
ohne die Vertragsbedienstete/den Vertragsbediensteten nicht zumutbar ist.“

**§ 14 Abs 3 GVBG (LST40027492, in Kraft seit 20. August 2002):** Wer die Anzeige- und Untersuchungspflicht nicht erfüllt,
„verliert er für die Dauer der Säumnis den Anspruch auf das Entgelt, es sei denn, er macht glaubhaft, dass der Erfüllung
dieser Verpflichtungen unabwendbare Hindernisse entgegengestanden sind.“

## Geltungsbeginn

§§ 26 Abs 4, 26g und 26i sowie § 26e Abs 1 und 2 stehen in der seit dem 1. März 2015 geltenden Fassung (§ 43 Abs 15 Z 1
GVBG, LGBl. Nr. 6/2015); die Funktionen mit Urlaubsjahr geben vor 2016 `none` (wie `StmkGVBG.Urlaub`), jene mit einem Tag vor dem 1. März 2015. § 26f gilt seit
1977, § 14 seit dem 20. August 2002; `entgeltverlust` gibt für frühere Tage `none`. § 26e Abs 3 (Verbrauch von Urlaub durch
Anordnung, 8. April bis 31. Dezember 2020) ist befristet außer Kraft und nicht modelliert.

## Lesarten

* **Kürzung (Abs 4):** Kalendertage der Zeiten werden vom Jahr abgezogen, das Ergebnis wird auf ganze Stunden aufgerundet
  (Abs 6). „Soweit er noch nicht verbraucht worden ist“: Bereits Verbrauchtes wird nicht zurückgenommen.
* **Mehrverbrauch (Abs 4 Satz 2):** Die Kürzung des später erworbenen Anspruchs nennt der Satz nur für die Z 1 bis 3; für die
  ungerechtfertigte Abwesenheit sagt der Text nichts (`none`).
* **Begonnener Monat (§ 26e Abs 2):** Die Dienstmonate laufen ab dem Tag des Beginns (15. Jänner bis 14. Februar). Nach dem
  sechsten Monat sagt Abs 2 nichts (`none`).
* **Erkrankung: Reihenfolge:** Feststehende Ausschlüsse (höchstens drei Tage, Vorsatz, Ausland ohne Krankenanstalt,
  ursächliche Erwerbstätigkeit, fehlende Mitteilung oder Bestätigung) gehen offenen Wertungen vor.
* **Pflege (Abs 7):** Es gelten die Abs 1 und 4: die Dreitagesgrenze, die Ausnahme für Vorsatz und grobe Fahrlässigkeit (auf
  das Herbeiführen der Erkrankung bezogen, *Lesart*) und die Mitteilung; die Pflege muss notwendig sein. Abs 2 und 3 nennt
  Abs 7 nicht. Die Unterbrechung wird auf das restliche Ausmaß der Pflegefreistellung angerechnet (§ 30b Abs 7); *Lesart:*
  Nur so viele Stunden bleiben vom Urlaub frei, wie von diesem Ausmaß noch übrig sind (`restPflegefreistellung`).

## Befunde

* **Ausland: Behandlung nötig (`stmk_erkrankung_grenze`):** Bei Erkrankung im Ausland zählt der Krankenstand ohne stationäre
  oder ambulante Behandlung in einer Krankenanstalt als Urlaub; bei Pflege eines Angehörigen nennt Abs 7 diese Bedingung nicht
  (`stmk_pflege_ausland`).
* **Verbrauch in den ersten sechs Monaten (`stmk_verbrauch_grenze`):** Ein Zwölftel des jährlichen Ausmaßes je
  begonnenem Monat.

## Rechtsprechung

Abfragen (RIS, 26. 12. 2026), Entscheidungstexte der Justiz: ‚Gemeinde-Vertragsbedienstetengesetz Entlassung‘ (18 Treffer),
‚… Kündigung Salzburg‘ (3), ‚… Urlaub Erkrankung‘ (0), ‚Gemeindevertragsbedienstetengesetz Ausbildungskosten‘ (1, anderes Land);
Rechtssätze zu ‚Stmk GVBG §35‘, ‚Sbg Gem-VBG §116‘ und ‚§119‘: keine Treffer. Die Treffer wurden nur auf Fundstellen zu den
modellierten Bestimmungen durchsucht. Zu §§ 14, 26, 26e bis 26g und 26i wurde nichts gefunden.

## Nicht modelliert

* § 26 Abs 7 (verlängerter Dienstplan) und Abs 8 (tageweiser Verbrauch) sowie § 26e Abs 1 Satz 1 und 3 (Festlegung,
  Schulferien): Ermessen ohne Rechengröße.
* § 26g Abs 5 (Inhalt der Bestätigung) und § 26i Abs 1 (abändernde Verfügung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 3, 26 Abs 4, 26e, 26f, 26g, 26i GVBG (Steiermark) | `stmk_verbrauch_grenze`, `stmk_erkrankung_grenze`

namespace AustrianLawLean.StmkGVBG.Verbrauch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassungen der §§ 26, 26e, 26g und 26i gelten seit dem 1. März 2015. -/
def erstesJahr : Nat := 2016

/-- Zeiten des § 26 Abs 4: Z 1 bis 3 (Karenz und Karenzurlaub, Außerdienststellung, Familienhospizfreistellung) und Z 4. -/
inductive Zeit where
  | freistellung
  | ungerechtfertigt
  deriving DecidableEq, Repr

/-- § 26 Abs 4 Satz 1 mit Abs 6: Ausmaß in Stunden in einem Jahr mit `fehltage` Kalendertagen der Zeiten des Abs 4, auf ganze
Stunden aufgerundet. Bereits Verbrauchtes (`verbraucht`) bleibt. `none` vor 2016. -/
def gekuerzt (jahr jahresStunden fehltage jahrestage verbraucht : Nat) : Option Nat :=
  if jahr < erstesJahr ∨ jahrestage = 0 then none
  else some (max verbraucht ((jahresStunden * (jahrestage - min fehltage jahrestage) + (jahrestage - 1)) / jahrestage))

/-- § 26 Abs 4 Satz 2: Stunden, um die der nach dem Wiederantritt erworbene Urlaub gekürzt wird. `aliquot` ist der aliquote
Anspruch, `verbraucht` der vor Antritt verbrauchte Urlaub. `none` vor 2016 und für die ungerechtfertigte Abwesenheit, für die
der Satz nichts anordnet. -/
def mehrverbrauch (jahr : Nat) (zeit : Zeit) (aliquot verbraucht : Nat) : Option Nat :=
  if jahr < erstesJahr then none
  else match zeit with
    | .freistellung => some (verbraucht - aliquot)
    | .ungerechtfertigt => none

/-- § 26e Abs 2: Der wievielte begonnene Monat des Dienstverhältnisses ist `tag`, wenn er in den ersten sechs Monaten ab
`beginn` liegt (Monatsrechnung ab dem Tag des Beginns)? `none` vor dem Beginn und danach, und am geklemmten Monatsende
(Beginn 31. März, Tag 30. April), wo offen ist, welcher Monat läuft. -/
def dienstmonat (beginn tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if [1, 2, 3, 4, 5, 6].any fun m =>
      decide ((Datum.plusMonate beginn m).tag < beginn.tag ∧ tag = Datum.plusMonate beginn m) then none
  else [1, 2, 3, 4, 5, 6].find? fun m => Datum.lt tag (Datum.plusMonate beginn m)

/-- § 26e Abs 2: Hält in den ersten sechs Dienstmonaten der Verbrauch von insgesamt `stunden` am `tag` die Obergrenze ein? `none` vor dem
1. März 2015, vor dem Beginn und nach dem sechsten Monat. -/
def verbrauchAmAnfang (beginn tag : Datum) (jahresStunden stunden : Nat) : Option Bool :=
  if Datum.lt tag ⟨2015, 3, 1⟩ then none
  else (dienstmonat beginn tag).map fun monat => decide (12 * stunden ≤ jahresStunden * monat)

/-- § 26e Abs 1 Satz 2: Anspruch, `stunden` ungeteilt zu verbrauchen. Bis zur Hälfte besteht er, soweit keine zwingenden
dienstlichen Gründe entgegenstehen; darüber sagt der Satz nichts (`none`). Stehen Gründe entgegen oder ist das offen, ist
`offen` („Soweit“: auch ein Teil kann bleiben). `none` vor 2016. -/
def ungeteilt (jahr jahresStunden stunden : Nat) (zwingendeGruende : Wertung) : Option Wertung :=
  if jahr < erstesJahr ∨ jahresStunden < 2 * stunden then none
  else some (match zwingendeGruende with
    | .nein => .ja
    | _ => .offen)

/-- § 26f: Vorgriff auf den Urlaub des nächsten Kalenderjahres. Eine Kann-Bestimmung: Ohne Antrag oder ohne besondere
Umstände `nein`, sonst `offen` (Ermessen). `none`, wenn der Vorgriff nicht das nächste Jahr betrifft oder vor 1977 liegt. -/
def vorgriff (jetzt jahrDesUrlaubs : Nat) (antrag : Bool) (besondereUmstaende : Wertung) : Option Wertung :=
  if jetzt < 1977 ∨ jahrDesUrlaubs ≠ jetzt + 1 then none
  else if antrag = false then some .nein
  else some (match besondereUmstaende with
    | .nein => .nein
    | _ => .offen)

/-- Erkrankung oder Unfall (§ 26g Abs 1 bis 6) oder Pflege eines Angehörigen (Abs 7). -/
inductive Anlass where
  | krankheit
  | unfall
  | pflege
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zur Verhinderung während des Urlaubs. -/
structure Verhinderung where
  anlass : Anlass
  /-- Dauer in Kalendertagen. -/
  kalendertage : Nat
  /-- Stunden, die nach dem Dienstplan in dieser Zeit Dienst gewesen wären. -/
  dienststunden : Nat
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt. -/
  vorsatzOderGrobeFahrlaessigkeit : Wertung
  imAusland : Bool
  /-- Stationäre oder ambulante Behandlung in einer Krankenanstalt. -/
  krankenanstalt : Bool
  /-- Dem Erholungszweck widersprechende Erwerbstätigkeit, mit der die Erkrankung ursächlich zusammenhängt. -/
  erwerbstaetigkeitUrsaechlich : Wertung
  /-- Mitteilung unverzüglich oder nach Wegfall des Hinderungsgrundes nachgeholt, und Bestätigung beim Wiederantritt ohne
  schuldhafte Verzögerung vorgelegt; im Ausland die dort vorgeschriebene Bestätigung, bei Behandlung in einer Krankenanstalt
  deren Bestätigung (§ 26g Abs 5). -/
  pflichtenErfuellt : Wertung
  /-- Abs 7: Die Pflege eines Angehörigen im Sinn der Pflegefreistellung ist notwendig (nur beim Anlass Pflege). -/
  pflegeNotwendig : Wertung
  /-- § 30b Abs 7: noch nicht verbrauchte Stunden der Pflegefreistellung nach Abs 3 und 4 (nur beim Anlass Pflege). -/
  restPflegefreistellung : Nat

/-- § 26g Abs 2 und 3 und die Vorsatzausnahme des Abs 1 als eine Wertung (bei Pflege nur Vorsatz und Notwendigkeit, siehe Lesarten). -/
def keinAusschluss (v : Verhinderung) : Wertung :=
  if v.anlass = .pflege then Wertung.und (Wertung.nicht v.vorsatzOderGrobeFahrlaessigkeit) v.pflegeNotwendig
  else if v.imAusland = true ∧ v.krankenanstalt = false then .nein
  else Wertung.und (Wertung.nicht v.vorsatzOderGrobeFahrlaessigkeit) (Wertung.nicht v.erwerbstaetigkeitUrsaechlich)

/-- § 26g: Werden die Dienststunden der Verhinderung nicht auf den Urlaub angerechnet? -/
def nichtAnzurechnen (v : Verhinderung) : Wertung :=
  if v.kalendertage ≤ 3 then .nein
  else Wertung.und (keinAusschluss v) v.pflichtenErfuellt

/-- § 26g Abs 1 (bei Pflege mit § 30b Abs 7 auf das restliche Ausmaß der Pflegefreistellung begrenzt): nicht angerechnete
Stunden; `none`, solange die Wertung offen ist. Für Urlaubsjahre vor 2016 `none`. -/
def freieStunden (jahr : Nat) (v : Verhinderung) : Option Nat :=
  if jahr < erstesJahr then none
  else match nichtAnzurechnen v with
    | .ja => some (if v.anlass = .pflege then min v.dienststunden v.restPflegefreistellung else v.dienststunden)
    | .nein => some 0
    | .offen => none

/-- § 26i Abs 2: Ersatz der Mehrauslagen in Cent. `nachReisegebuehr` ist der Teil, den § 15 Landes-Reisegebührengesetz ersetzt;
`angehoerigeCent` sind die Mehrauslagen für im gemeinsamen Haushalt lebende nahe Angehörige, die nur zählen, wenn ihnen der
Urlaub ohne die oder den Bediensteten nicht zumutbar ist. -/
def mehrauslagenErsatz (stichtag : Datum) (eigeneCent nachReisegebuehr angehoerigeCent : Nat)
    (verfuegungOderRueckberufung : Bool) (ohneNichtZumutbar : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨2015, 3, 1⟩ then none
  else if verfuegungOderRueckberufung = false then some 0
  else match ohneNichtZumutbar with
    | .ja => some (eigeneCent + angehoerigeCent - nachReisegebuehr)
    | .nein => some (eigeneCent - nachReisegebuehr)
    | .offen => if angehoerigeCent = 0 then some (eigeneCent - nachReisegebuehr) else none

/-- § 14 Abs 3: Entgeltverlust für die Dauer der Säumnis. `ja`: Verlust. Ohne Pflichtverletzung `nein`; bei Verletzung `nein`,
wenn unabwendbare Hindernisse glaubhaft sind. `none` vor dem 20. August 2002. -/
def entgeltverlust (tag : Datum) (pflichtVerletzt : Bool) (hindernisGlaubhaft : Wertung) : Option Wertung :=
  if Datum.lt tag ⟨2002, 8, 20⟩ then none
  else if pflichtVerletzt then some (Wertung.nicht hindernisGlaubhaft)
  else some .nein

/-! ## Sätze -/

/-- § 26e Abs 2, Grenze beidseitig: Beginn 15. Jänner 2027. Bis 14. Februar läuft der erste Monat (200 durch 12 sind 16,67:
16 Stunden, 17 nicht), am 15. Februar der zweite; der sechste endet am 14. Juli, ab dem 15. Juli gibt es keine Grenze mehr. -/
theorem stmk_verbrauch_grenze :
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 2, 14⟩ 200 16 = some true ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 2, 14⟩ 200 17 = some false ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ 200 17 = some true ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ 200 100 = some true ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ 200 101 = some false ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ 200 200 = none ∧
    verbrauchAmAnfang ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ 200 0 = none ∧
    verbrauchAmAnfang ⟨2015, 1, 1⟩ ⟨2015, 2, 28⟩ 200 1 = none := by
  decide +kernel

/-- § 26 Abs 4: ein halbes Jahr Karenz (183 von 365 Tagen) lässt 200 Stunden auf 100 (99,7 aufgerundet); Verbrauchtes bleibt,
ein ganzes Jahr lässt nichts. -/
theorem stmk_kuerzung :
    gekuerzt 2027 200 183 365 0 = some 100 ∧ gekuerzt 2027 200 183 365 120 = some 120 ∧
    gekuerzt 2027 200 365 365 0 = some 0 ∧ gekuerzt 2027 240 0 365 0 = some 240 ∧ gekuerzt 2015 200 0 365 0 = none := by
  decide

/-- § 26 Abs 4: Ohne Verbrauch ist das gekürzte Ausmaß nie größer als das ungekürzte, auch bei Aufrundung. -/
theorem stmk_kuerzung_hoechstens (jahr h f t : Nat) (hj : erstesJahr ≤ jahr) (ht : 0 < t) :
    ∃ s, gekuerzt jahr h f t 0 = some s ∧ s ≤ h := by
  have hn : ¬(jahr < erstesJahr ∨ t = 0) := by omega
  refine ⟨_, by rw [gekuerzt, ite_eq_right hn], ?_⟩
  have hm : h * (t - min f t) ≤ h * t := Nat.mul_le_mul_left h (Nat.sub_le _ _)
  have hq : (h * (t - min f t) + (t - 1)) / t ≤ h := by
    apply Nat.le_of_lt_succ
    apply Nat.div_lt_of_lt_mul
    rw [Nat.mul_succ, Nat.mul_comm t h]
    omega
  omega

/-- Beispiel: Anwendung des Satzes bei 100 Fehltagen. -/
example : ∃ s, gekuerzt 2027 200 100 365 0 = some s ∧ s ≤ 200 :=
  stmk_kuerzung_hoechstens 2027 200 100 365 (by decide) (by decide)

/-- § 26 Abs 4 Satz 2: 40 Stunden über dem aliquoten Anspruch kürzen den späteren um 40; für die ungerechtfertigte Abwesenheit
keine Anordnung. -/
theorem stmk_mehrverbrauch :
    mehrverbrauch 2027 .freistellung 100 140 = some 40 ∧ mehrverbrauch 2027 .freistellung 100 80 = some 0 ∧
    mehrverbrauch 2027 .ungerechtfertigt 100 140 = none := by
  decide

/-- § 26e Abs 1: Bis zur Hälfte besteht der Anspruch ohne Gegengründe; mit Gründen offen, darüber ohne Regel. -/
theorem stmk_ungeteilt :
    ungeteilt 2027 200 100 .nein = some .ja ∧ ungeteilt 2027 200 101 .nein = none ∧
    ungeteilt 2027 200 100 .ja = some .offen ∧ ungeteilt 2027 200 100 .offen = some .offen := by
  decide

/-- § 26f: Ermessen, aber ohne Antrag oder Umstände nicht; nur auf das nächste Jahr. -/
theorem stmk_vorgriff :
    vorgriff 2027 2028 true .ja = some .offen ∧ vorgriff 2027 2028 false .ja = some .nein ∧
    vorgriff 2027 2028 true .nein = some .nein ∧ vorgriff 2027 2029 true .ja = none := by
  decide

/-- Vier Tage Grippe im Inland mit erfüllten Pflichten. -/
def beispielKrank : Verhinderung :=
  { anlass := .krankheit, kalendertage := 4, dienststunden := 32, vorsatzOderGrobeFahrlaessigkeit := .nein,
    imAusland := false, krankenanstalt := false, erwerbstaetigkeitUrsaechlich := .nein, pflichtenErfuellt := .ja,
    pflegeNotwendig := .ja, restPflegefreistellung := 40 }

/-- § 26g, Grenzen: vier Tage zählen nicht als Urlaub, drei schon; im Ausland nur mit Krankenanstalt; Vorsatz, ursächliche
Erwerbstätigkeit und fehlende Meldung schließen aus; der Unfall ist gleich behandelt. -/
theorem stmk_erkrankung_grenze :
    freieStunden 2027 beispielKrank = some 32 ∧
    freieStunden 2027 { beispielKrank with kalendertage := 3 } = some 0 ∧
    freieStunden 2027 { beispielKrank with imAusland := true } = some 0 ∧
    freieStunden 2027 { beispielKrank with imAusland := true, krankenanstalt := true } = some 32 ∧
    freieStunden 2027 { beispielKrank with vorsatzOderGrobeFahrlaessigkeit := .ja } = some 0 ∧
    freieStunden 2027 { beispielKrank with erwerbstaetigkeitUrsaechlich := .ja } = some 0 ∧
    freieStunden 2027 { beispielKrank with pflichtenErfuellt := .nein } = some 0 ∧
    freieStunden 2027 { beispielKrank with pflichtenErfuellt := .offen } = none ∧
    freieStunden 2027 { beispielKrank with anlass := .unfall } = some 32 ∧
    freieStunden 2015 beispielKrank = none := by
  decide

/-- § 26g Abs 7: Bei der Pflege eines Angehörigen im Ausland nennt der Text die Behandlung nicht als Bedingung; die
Mitteilungspflicht und die Dreitagesgrenze gelten. -/
theorem stmk_pflege_ausland :
    freieStunden 2027 { beispielKrank with anlass := .pflege, imAusland := true } = some 32 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, kalendertage := 3 } = some 0 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, pflichtenErfuellt := .nein } = some 0 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, pflegeNotwendig := .nein } = some 0 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, vorsatzOderGrobeFahrlaessigkeit := .ja } = some 0 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, restPflegefreistellung := 8 } = some 8 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, restPflegefreistellung := 32 } = some 32 ∧
    freieStunden 2027 { beispielKrank with anlass := .pflege, restPflegefreistellung := 0 } = some 0 ∧
    freieStunden 2027 { beispielKrank with restPflegefreistellung := 0 } = some 32 := by
  decide

/-- § 26i Abs 2: ohne Verfügung nichts; Reisegebühren werden abgezogen; Angehörige nur bei Unzumutbarkeit. -/
theorem stmk_mehrauslagen :
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 20000 30000 false .ja = some 0 ∧ mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 20000 30000 true .ja = some 60000 ∧
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 20000 30000 true .nein = some 30000 ∧ mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 20000 30000 true .offen = none ∧
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 20000 0 true .offen = some 30000 ∧
    mehrauslagenErsatz ⟨2015, 2, 28⟩ 50000 20000 0 true .ja = none := by
  decide

/-- § 14 Abs 3: Verlust nur bei Verletzung ohne glaubhaftes Hindernis. -/
theorem stmk_entgeltverlust :
    entgeltverlust ⟨2027, 1, 1⟩ true .nein = some .ja ∧ entgeltverlust ⟨2027, 1, 1⟩ true .ja = some .nein ∧
    entgeltverlust ⟨2027, 1, 1⟩ true .offen = some .offen ∧ entgeltverlust ⟨2027, 1, 1⟩ false .nein = some .nein ∧
    entgeltverlust ⟨2002, 8, 19⟩ true .nein = none ∧ entgeltverlust ⟨2002, 8, 20⟩ true .nein = some .ja := by
  decide

end AustrianLawLean.StmkGVBG.Verbrauch
