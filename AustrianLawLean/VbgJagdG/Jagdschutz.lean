import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Jagdgesetz: Jagdschutzdienst (§§ 51 bis 53 Vlbg. JagdG)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000567, Abruf 28. Dezember 2026. Dokumentnummern: § 51 (`LVB40007413`),
§ 52 (`LVB40011806`), § 53 (`LVB40041915`).

Zitate (wörtlich):
* **§ 51 Abs 2 (Satz 4):** „In einem Jagdgebiet mit mehr als 1800 ha anrechenbarer Fläche (§ 6) muss mindestens ein
  vollbeschäftigtes Jagdschutzorgan (Berufsjäger) bestellt sein, es sei denn, es fallen Aufgaben des Jagdschutzdienstes nur in
  geringem Umfang an.“
* **§ 51 Abs 4 (Satz 1 und 2):** „Das Jagdschutzorgan ist für die Dauer des Jagdpachtverhältnisses zu bestellen. Wenn der
  Jagdverfügungsberechtigte die Jagd selbst nutzt, ist es für mindestens sechs Jahre, höchstens aber für die Dauer der
  Jagdnutzung in Dienst zu stellen.“
* **§ 51 Abs 6 (Satz 1, Bedingungen):** „wenn er die Voraussetzungen gemäß § 52 erfüllt, das Jagdgebiet eine anrechenbare Fläche
  von weniger als 500 ha aufweist und Aufgaben des Jagdschutzdienstes nur in geringem Umfang anfallen.“
* **§ 52 Abs 1 (Satz 2):** „Ein Jagdschutzorgan darf nicht für mehr als 1800 ha anrechenbare Fläche (§ 6) zuständig sein, es sei
  denn, es handelt sich um ein vollbeschäftigtes Jagdschutzorgan (Berufsjäger) oder es fallen Aufgaben des Jagdschutzdienstes
  nur in geringem Umfang an.“
* **§ 52 Abs 3:** „Personen zugelassen werden, die das 18. Lebensjahr vollendet und zwei Ausbildungsjahre in einem von der Behörde
  für die Ausbildung von Jagdschutzorganen zugelassenen Jagdbetrieb abgeleistet haben.“
* **§ 52 Abs 4 (Satz 3):** „Die Jagdschutzprüfung kann höchstens zweimal wiederholt werden, wobei zwischen der ersten und zweiten
  Wiederholungsprüfung eine Wartezeit von mindestens einem Jahr einzuhalten ist.“
* **§ 53 Abs 4:** „Das Jagdschutzorgan darf nur Personen festnehmen, die es entgegen § 32 Abs. 1 jagend oder mit Jagdbeute
  antrifft, wenn sie ihm unbekannt sind, sich nicht ausweisen und ihre Identität auch sonst nicht sofort feststellbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 51 in der gelesenen Fassung gilt seit 1. Oktober 2008, § 52 seit 13. Mai 2016, § 53 seit 8. Dezember 2021. Die Funktionen mit
einem Tag als Eingabe geben davor `none`; `freilassen` hat keinen. Vor dem Gesetz bestellte Organe gelten weiter (§ 69 Abs 5).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH, je Bestimmung): § 51 zwei Rechtssätze, § 52 keiner, § 53 einer.

* VwGH 22. November 2016, Ra 2016/03/0089, ECLI:AT:VWGH:2016:RA2016030089.L01: Zu den Dienstpflichten gehört, Übertretungen im
  beaufsichtigten Gebiet anzuzeigen (§ 53 Abs 1; nicht modelliert).
* Der zweite Rechtssatz zu § 51 (92/03/0238, 1994) betrifft das Verfahren; er ändert hier nichts.

## Befunde

* **Berufsjäger erst über 1 800 Hektar (`berufsjaeger_grenze_vbg_jagd`), Befreiung von der Bestellpflicht nur unter 500 Hektar
  (`entbindung_grenze`).**
* **Ein Organ darf höchstens 1 800 Hektar betreuen, außer als Berufsjäger oder bei geringem Aufwand (`flaeche_grenze_vbg_jagd`).**

## Annahmen

Die Befugnisse nach § 53 setzen voraus, dass das Organ in Ausübung seines Dienstes handelt; das ist keine Eingabe. Ein `false`
heißt nur ‚nicht nach § 53 erlaubt‘.

## Nicht geprüft

Die Funktion zur Festnahme (§ 53 Abs 4) prüft nur die Merkmale des Jagdgesetzes. Ob der Eingriff zum Zweck der Maßnahme außer Verhältnis steht (ein
Freiheitsentzug darf das nach Art 1 Abs 3 PersFrG nicht), das Hausrecht und die Schonung der Person sind keine Eingaben: `true` heißt nur, dass
die Merkmale vorliegen.

## Nicht modelliert

* § 51 Abs 4 Satz 1 (Bestellung für die Dauer des Pachtverhältnisses).
* Die Verlässlichkeit und körperliche und geistige Eignung (Abs 1 lit c, d): Wertung `eignung`.
* Das Töten von Hunden und Katzen durch das Jagdschutzorgan (§ 34).
* Prüfungskommission, Prüfungsstoff und Verordnung (§ 52 Abs 2, 4 und 5), Anerkennung nach Abs 6.
* § 51 Abs 2 im Übrigen (Zahl und Beschäftigungsausmaß nach Größe und Wildbestand: Ermessen), Abs 5 (Angelobung, Ausweis),
  § 53 Abs 1 und 2 (Aufgaben ohne eigene Zahl), Abs 3 über die Festnahme hinaus, Abs 5 außer der Freilassung und
  Rückgabe.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000567/p51/abs1: Einrichtung eines ständigen Jagdschutzdienstes: Aufgabenzuweisung ohne Zahl oder Frist.
* @nicht-modelliert 20000567/p51/abs2/satz1-3: Zahl und Beschäftigungsausmaß der Organe nach Bedarf, Größe und Wildbestand: Wertung ohne Zahl; wer zu
  bestellen hat, richtet sich nach dem Pachtvertrag.
* @nicht-modelliert 20000567/p51/abs2/satz5: Bescheid über den Umfang der Bestellung: Ermessen.
* @nicht-modelliert 20000567/p51/abs4/satz1: Die Dauer richtet sich nach dem Jagdpachtverhältnis; eine eigene Zahl oder Grenze nennt der
  Satz nicht.
* @nicht-modelliert 20000567/p51/abs5: Angelobung, Ausweis und Abzeichen.
* @nicht-modelliert 20000567/p51/abs6/satz2: Aufgaben und Befugnisse des Jagdschutzbeauftragten: Verweis auf § 53 Abs 1, 3 und 4; die Funktionen
  unterscheiden nicht, wer handelt.
* @nicht-modelliert 20000567/p51/abs6/satz3: Verweis auf Abs. 5 (Angelobung, Ausweis).
* @nicht-modelliert 20000567/p51/abs6/satz4: Fassungsvermerk.
* @nicht-modelliert 20000567/p52/abs2: Prüfungskommission.
* @nicht-modelliert 20000567/p52/abs4/satz1: Schriftlicher und mündlicher Teil der Prüfung.
* @nicht-modelliert 20000567/p52/abs4/satz2: Prüfungsstoff.
* @nicht-modelliert 20000567/p52/abs5: Verordnungsermächtigung.
* @nicht-modelliert 20000567/p52/abs6: Anerkennung von Ausbildungsnachweisen: Die Funktionen nehmen „bestanden oder anerkannt“ als Eingabe.
* @nicht-modelliert 20000567/p53/abs1: Aufsichts- und Meldepflichten ohne Zahl oder Frist.
* @nicht-modelliert 20000567/p53/abs2: Beratung und Maßnahmen bei Gefahr im Verzug: Wertung ohne gerechnete Grenze.
* @nicht-modelliert 20000567/p53/abs3: Befugnisse zur Identitätsfeststellung und Beschlagnahme: nicht gerechnet; die Festnahme steht in Abs. 4.
* @nicht-modelliert 20000567/p53/abs5/satz1: Übergabe an die Behörde ohne Verzug: keine gerechnete Frist.
* @nicht-modelliert 20000567/p53/abs5/satz3: Belehrung über die Gründe der Festnahme.
* @nicht-modelliert 20000567/p53/abs5/satz4: Schonung der Person: Verhaltensregel ohne genannte Rechtsfolge.
* @nicht-modelliert 20000567/p53/abs5/satz5: Fassungsvermerk.
-/

-- Modultabelle: §§ 51 bis 53 Vlbg. JagdG | `flaeche_grenze_vbg_jagd`, `wiederholung_grenze_vbg_jagd`

namespace AustrianLawLean.VbgJagdG.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung des § 51. -/
def giltAb51 : Datum := ⟨2008, 10, 1⟩

/-- Beginn der Fassung des § 52. -/
def giltAb52 : Datum := ⟨2016, 5, 13⟩

/-- Beginn der Fassung des § 53. -/
def giltAb53 : Datum := ⟨2021, 12, 8⟩

/-- § 51 Abs 2 Satz 4: Muss ein Berufsjäger bestellt sein? Über 1 800 Hektar anrechenbarer Fläche, außer die Aufgaben fallen
    nur in geringem Umfang an.
    @key 20000567/p51/abs2/satz4 -/
def berufsjaegerPflicht (hektar : Nat) (geringerUmfang : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb51 then none else some (decide (1800 < hektar) && !geringerUmfang)

/-- § 51 Abs 6: Kann die Behörde den Berechtigten von der Bestellpflicht entbinden? Er muss die Voraussetzungen des § 52
    erfüllen, das Gebiet weniger als 500 Hektar haben und der Aufwand gering sein. „kann“: Ermessen der Behörde.
    @key 20000567/p51/abs6/satz1 -/
def entbindungZulaessig (hektar : Nat) (voraussetzungenP52 geringerUmfang : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb51 then none else some (voraussetzungenP52 && decide (hektar < 500) && geringerUmfang)

/-- § 51 Abs 3 Satz 2 und 3: Ist die Genehmigung zu erteilen? Die Voraussetzungen des § 52 und die Zustimmung des
    Jagdverfügungsberechtigten; eine aus unsachlichen Gründen verweigerte Zustimmung ersetzt die Behörde.
    @key 20000567/p51/abs3/satz1-3 -/
def genehmigungZuErteilen (voraussetzungenP52 zustimmung verweigerungUnsachlich : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb51 then none else some (voraussetzungenP52 && (zustimmung || verweigerungUnsachlich))

/-- § 51 Abs 3 Satz 4: Ist die Genehmigung zu widerrufen? Die Voraussetzungen fehlen oder die Pflichten werden mehrfach
    verletzt.
    @key 20000567/p51/abs3/satz4 -/
def widerrufZwingend (voraussetzungenP52 mehrfachVerletzt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb51 then none else some (!voraussetzungenP52 || mehrfachVerletzt)

/-- § 51 Abs 4 Satz 2: Bei Selbstnutzung ist das Organ für mindestens sechs Jahre, höchstens aber für die Dauer der
    Jagdnutzung in Dienst zu stellen. Ist die Jagdnutzung kürzer als sechs Jahre, gilt die kürzere Dauer. `dienstMonate` und
    `nutzungMonate` in Monaten.
    @key 20000567/p51/abs4/satz2 -/
def dienstDauerZulaessig (dienstMonate nutzungMonate : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb51 then none
  else some (decide (min 72 nutzungMonate ≤ dienstMonate) && decide (dienstMonate ≤ nutzungMonate))

/-- § 51 Abs 4 Satz 3: Darf das Jagdschutzorgan vorzeitig enthoben werden? Gegen seinen Willen ist die Zustimmung der
    Behörde nötig: ohne sie `nein`. Sonst `offen`, denn der Satz nennt nur diese eine Voraussetzung. `none` vor dem
    Geltungsbeginn.
    @key 20000567/p51/abs4/satz3 -/
def enthebungZulaessig (gegenWillen behoerdeStimmtZu : Bool) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb51 then none
  else some (if gegenWillen && !behoerdeStimmtZu then .nein else .offen)

/-- § 51 Abs 4 Satz 4: Hat die Behörde der vorzeitigen Enthebung zuzustimmen (nach Anhören des Jagdverfügungsberechtigten)?
    `entgegenstehend`: Die Enthebung erfolgt aus Gründen, die dem öffentlichen Interesse an einem wirksamen Jagdschutzdienst
    entgegenstehen. Stehen sie nicht entgegen, `ja`; sonst `offen`, denn der Satz regelt diesen Fall nicht. `none` vor dem
    Geltungsbeginn.
    @key 20000567/p51/abs4/satz4 -/
def zustimmungZuErteilen (entgegenstehend : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb51 then none
  else some (match entgegenstehend with
    | .nein => .ja
    | _ => .offen)

example : enthebungZulaessig true false ⟨2026, 1, 1⟩ = some .nein ∧ enthebungZulaessig true true ⟨2026, 1, 1⟩ = some .offen ∧
    zustimmungZuErteilen .nein ⟨2026, 1, 1⟩ = some .ja ∧ zustimmungZuErteilen .ja ⟨2026, 1, 1⟩ = some .offen := by decide

/-- § 52 Abs 1 Satz 1: Kann die Person bestellt werden? Staatsbürgerschaft, Jagdkarte, Eignung (Wertung), Verfügbarkeit und
    bestandene oder nach § 52 Abs 6 anerkannte Jagdschutzprüfung (`pruefung`). `ja` heißt nur, dass diese Voraussetzungen des
    Satzes 1 erfüllt sind; die Flächengrenze (Satz 2, `flaecheZulaessig`) ist hier nicht geprüft. Ohne österreichische
    Staatsbürgerschaft `nein`, für Staatsangehörige eines anderen EU-Staats, des EWR oder der Schweiz (`euEwrSchweiz`) `offen`:
    Art 45 und 49 AEUV (mit der Ausnahme für die öffentliche Verwaltung) stehen dem Wortlaut womöglich entgegen.
    @key 20000567/p52/abs1/satz1
    @key 20000567/p52/abs1/lita
    @key 20000567/p52/abs1/litb
    @key 20000567/p52/abs1/litc
    @key 20000567/p52/abs1/litd
    @key 20000567/p52/abs1/lite -/
def bestellbar (oesterreicher euEwrSchweiz jagdkarte verfuegbar pruefung : Bool) (eignung : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb52 then none
  else
    let staat : Wertung := if oesterreicher then .ja else if euEwrSchweiz then .offen else .nein
    some (Wertung.und staat (Wertung.und (.ofBool (jagdkarte && verfuegbar && pruefung)) eignung))

/-- § 52 Abs 1 Satz 2: Darf ein Organ für diese Fläche zuständig sein? Bis 1 800 Hektar jedes, darüber nur Berufsjäger oder
    bei geringem Umfang.
    @key 20000567/p52/abs1/s1 -/
def flaecheZulaessig (hektar : Nat) (berufsjaeger geringerUmfang : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb52 then none else some (decide (hektar ≤ 1800) || berufsjaeger || geringerUmfang)

/-- § 52 Abs 3: Darf die Person zur Jagdschutzprüfung zugelassen werden? „nur“, wenn sie 18 Jahre vollendet und zwei
    Ausbildungsjahre abgeleistet hat (nach Abs 6 anerkannte zählen mit): notwendige Bedingungen. Fehlt eine, `nein`; sonst
    `offen`, denn der Satz sagt nicht, dass dann zuzulassen ist.
    @key 20000567/p52/abs3 -/
def pruefungsZulassung (alter ausbildungsjahre : Nat) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb52 then none
  else some (if decide (18 ≤ alter) && decide (2 ≤ ausbildungsjahre) then .offen else .nein)

/-- § 52 Abs 4 Satz 3: Ist die Wiederholung am Tag `tag` zulässig? `antritte` sind die bisherigen Antritte (ohne Antritt gibt es keine Wiederholung; fehlt beim zweiten das Datum,
    `none`); die erste
    Wiederholung ist der zweite Antritt, höchstens zwei Wiederholungen. Vor der zweiten Wiederholung ist mindestens ein Jahr
    seit der ersten (`ersteWiederholung`) zu warten. **Lesart:** Das Jahr ist am Jahrestag erfüllt.
    @key 20000567/p52/abs4/satz3 -/
def wiederholungZulaessig (antritte : Nat) (ersteWiederholung : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb52 then none
  else match antritte, ersteWiederholung with
    | 0, _ => some false
    | 1, _ => some true
    | 2, some e => some (Datum.le (Datum.plusJahre e 1) tag)
    | 2, none => none
    | _, _ => some false

/-- § 53 Abs 4: Darf das Organ festnehmen? Nur wer entgegen § 32 Abs 1 jagend oder mit Jagdbeute angetroffen wird, unbekannt
    ist, sich nicht ausweist und nicht sofort feststellbar ist. Verhältnismäßigkeit und Schonung sind nicht geprüft.
    @key 20000567/p53/abs4 -/
def festnahmeZulaessig (jagendOderMitBeute bekannt weistAus sofortFeststellbar : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb53 then none else some (jagendOderMitBeute && !bekannt && !weistAus && !sofortFeststellbar)

/-- § 53 Abs 5 Satz 2: Freilassung oder Rückgabe, wenn der Grund vor der Übergabe wegfällt.
    @key 20000567/p53/abs5/satz2 -/
def freilassen (grundEntfallen schonUebergeben : Bool) : Bool := grundEntfallen && !schonUebergeben

/-! ## Sätze -/

/-- 1 800 Hektar verlangen noch keinen Berufsjäger, 1 801 schon, außer bei geringem Umfang. -/
theorem berufsjaeger_grenze_vbg_jagd :
    berufsjaegerPflicht 1800 false ⟨2026, 1, 1⟩ = some false ∧ berufsjaegerPflicht 1801 false ⟨2026, 1, 1⟩ = some true ∧
    berufsjaegerPflicht 5000 true ⟨2026, 1, 1⟩ = some false ∧ berufsjaegerPflicht 1801 false ⟨2008, 9, 30⟩ = none := by
  decide +kernel

/-- Entbindung nur unter 500 Hektar. -/
theorem entbindung_grenze :
    entbindungZulaessig 499 true true ⟨2026, 1, 1⟩ = some true ∧ entbindungZulaessig 500 true true ⟨2026, 1, 1⟩ = some false ∧
    entbindungZulaessig 100 false true ⟨2026, 1, 1⟩ = some false ∧ entbindungZulaessig 100 true false ⟨2026, 1, 1⟩ = some false := by
  decide +kernel

/-- Das Organ darf 1 800 Hektar betreuen, mehr nur als Berufsjäger oder bei geringem Umfang. -/
theorem flaeche_grenze_vbg_jagd :
    flaecheZulaessig 1800 false false ⟨2026, 1, 1⟩ = some true ∧ flaecheZulaessig 1801 false false ⟨2026, 1, 1⟩ = some false ∧
    flaecheZulaessig 1801 true false ⟨2026, 1, 1⟩ = some true ∧ flaecheZulaessig 1801 false true ⟨2026, 1, 1⟩ = some true := by
  decide +kernel

/-- Sechs Jahre Mindestdauer, außer die Jagdnutzung dauert selbst kürzer; länger als die Nutzung nie. -/
theorem dauer_grenzen_vbg_jagd :
    dienstDauerZulaessig 72 120 ⟨2026, 1, 1⟩ = some true ∧ dienstDauerZulaessig 71 120 ⟨2026, 1, 1⟩ = some false ∧
    dienstDauerZulaessig 36 36 ⟨2026, 1, 1⟩ = some true ∧ dienstDauerZulaessig 121 120 ⟨2026, 1, 1⟩ = some false := by
  decide +kernel

/-- Die zweite Wiederholung erst ein Jahr nach der ersten, eine dritte nie. -/
theorem wiederholung_grenze_vbg_jagd :
    wiederholungZulaessig 2 (some ⟨2025, 5, 10⟩) ⟨2026, 5, 9⟩ = some false ∧
    wiederholungZulaessig 2 (some ⟨2025, 5, 10⟩) ⟨2026, 5, 10⟩ = some true ∧
    wiederholungZulaessig 3 (some ⟨2020, 1, 1⟩) ⟨2026, 5, 10⟩ = some false ∧
    wiederholungZulaessig 1 none ⟨2026, 5, 10⟩ = some true ∧
    wiederholungZulaessig 2 none ⟨2026, 5, 10⟩ = none := by decide +kernel

/-- Feststehende Ausschlüsse schlagen die offene Eignung. -/
theorem feststehend_nein (e : Wertung) (tag : Datum) (h : Datum.lt tag giltAb52 = false) (o u j v : Bool) :
    bestellbar o u j v false e tag = some .nein := by
  cases o <;> cases u <;> cases e <;> simp [bestellbar, h, Wertung.und, Wertung.ofBool]

/-- Ohne österreichische Staatsbürgerschaft: Drittstaat nein, EU, EWR oder Schweiz offen. -/
example : bestellbar false false true true true .ja ⟨2026, 1, 1⟩ = some .nein ∧
    bestellbar false true true true true .ja ⟨2026, 1, 1⟩ = some .offen ∧
    bestellbar true false true true true .ja ⟨2026, 1, 1⟩ = some .ja ∧
    bestellbar false true true true false .ja ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

example : bestellbar true false true true true .offen ⟨2026, 1, 1⟩ = some .offen := by decide +kernel
example : genehmigungZuErteilen true false true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : genehmigungZuErteilen true false false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : widerrufZwingend true false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : widerrufZwingend false false ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : pruefungsZulassung 18 2 ⟨2026, 1, 1⟩ = some .offen := by decide +kernel
example : pruefungsZulassung 17 2 ⟨2026, 1, 1⟩ = some .nein ∧ pruefungsZulassung 30 1 ⟨2026, 1, 1⟩ = some .nein := by
  decide +kernel
example : festnahmeZulaessig true false false false ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : festnahmeZulaessig false false false false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : festnahmeZulaessig true true false false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : freilassen true false = true ∧ freilassen true true = false := by decide

end AustrianLawLean.VbgJagdG.Jagdschutz
