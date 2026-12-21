import AustrianLawLean.AGesVG.Verhuellungsverbot
import AustrianLawLean.VersG.Ordnung

/-!
# Verhüllungsverbot und Vermummungsverbot bei Versammlungen (§ 2 AGesVG, § 9 Abs 1 Z 1 VersG)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, Anti-Gesichtsverhüllungsgesetz (AGesVG, BGBl. I Nr. 68/2017,
Gesetzesnummer `20009892`): § 2 (`NOR40193539`). Zum Vergleich § 22 Abs 2 VStG (`NOR40147707`, RIS 21. Dezember 2026) und § 9 Abs 1 Z 1 und Abs 3 des Versammlungsgesetzes 1953 in der Fassung des Moduls
`VersG.Ordnung` (dort wörtlich zitiert und mit Dokumentnummer). Dieses Modul hat keine eigene Bestimmung; es verbindet zwei Verbote, die auf
denselben Sachverhalt treffen können.

Zitate:
* **§ 2 Abs 1 Satz 1 AGesVG (Merkmale):** „Wer an öffentlichen Orten oder in öffentlichen Gebäuden seine Gesichtszüge durch Kleidung oder andere Gegenstände in einer Weise verhüllt oder verbirgt, dass sie nicht mehr erkennbar sind, begeht eine Verwaltungsübertretung“.
* **§ 9 Abs 1 Z 1 VersG (nur zum Vergleich, wie im Modul `VersG.Ordnung` zitiert):** ‚An einer Versammlung dürfen keine Personen teilnehmen, 1. die ihre Gesichtszüge durch Kleidung oder andere Gegenstände verhüllen oder verbergen, um ihre Wiedererkennung im Zusammenhang mit der Versammlung zu verhindern‘.
* **§ 22 Abs 2 VStG, Satz 1 (nur zum Vergleich gelesen):** ‚Hat jemand durch mehrere selbstständige Taten mehrere Verwaltungsübertretungen begangen oder fällt eine Tat unter mehrere einander nicht ausschließende Strafdrohungen, so sind die Strafen nebeneinander zu verhängen.‘
* **§ 9 Abs 3 VersG:** ‚Darüber hinaus kann von der Durchsetzung der Verbote nach Abs. 1 abgesehen werden, wenn eine Gefährdung der öffentlichen Ordnung, Ruhe und Sicherheit nicht zu besorgen ist.‘

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Kein Rechtssatz von VwGH oder VfGH (Abfrage vom 21. Dezember 2026, siehe `Verhuellungsverbot`) behandelt das Zusammentreffen beider Verbote. Der Sachverhalt der
VwGH-Entscheidung Ro 2020/01/0006 (Sturmhaube bei einer körperlichen Auseinandersetzung mit Anhängern eines anderen Fußballclubs) betrifft nach dem Rechtssatz
(ECLI:AT:VWGH:2020:RO2020010006.J03) § 2 Abs 1 AGesVG; ob er auch eine Versammlung im Sinn des VersG war, sagt der Rechtssatz nicht.

## Spannungen

Keine Abweichung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Konkurrenz beider Verbote:** Ob und wie eine Person, die bei einer Versammlung an einem öffentlichen Ort ihre Gesichtszüge zur Verhinderung der Wiedererkennung verhüllt, nach beiden Normen belangt werden kann sagt weder das AGesVG noch das VersG. Für Strafdrohungen, die einander nicht ausschließen, ordnet § 22 Abs 2 VStG die Kumulation an (die Strafen sind nebeneinander zu verhängen); offen ist nur, ob sich die beiden Strafdrohungen ausschließen (Spezialität, Konsumtion). Das Modell führt dafür den eigenen Ausgang ‚beide verletzt, Ausschluss offen‘ (`konkurrenz`, `konkurrenz_beide_ausschluss_offen`) und entscheidet es nicht.
* **Absehen von der Durchsetzung (§ 9 Abs 3 VersG):** Das VersG erlaubt, von der Durchsetzung des Verbots abzusehen, wenn keine Gefährdung der öffentlichen Ordnung zu besorgen ist; das AGesVG kennt keine solche Befugnis. Ob die Behörde nach dem AGesVG absehen kann, wenn nach § 9 Abs 3 VersG abgesehen werden darf, sagt kein Text; das Modell lässt § 9 Abs 3 VersG nicht in die Zuordnung eingehen.
* **‚Im Rahmen … Veranstaltungen‘ (§ 2 Abs 2 AGesVG) gegenüber ‚Versammlung‘ (VersG):** Ob eine Versammlung eine künstlerische, kulturelle oder traditionelle Veranstaltung im Sinn des Abs 2 sein kann (etwa ein Fest oder Umzug), ist weder im Text noch in einem gelesenen Rechtssatz beantwortet; das Modell nimmt die Gründe des Abs 2 als Eingaben (die Eingabe zu den Gründen, siehe `Verhuellungsverbot`).
* **Absicht:** § 9 Abs 1 Z 1 VersG verlangt die Absicht, die Wiedererkennung zu verhindern; § 2 AGesVG verlangt sie nicht (VwGH: die Gründe sind für den Tatbestand unerheblich). Eine Verhüllung ohne diese Absicht (etwa bei einer Versammlung aus gesundheitlichen Gründen) kann also nur unter das AGesVG fallen (`nur_agesvg_ohne_absicht`).

## Befunde

* **Das AGesVG deckt die Verhüllung des VersG, soweit die Gesichtszüge nicht mehr erkennbar sind (`versg_z1_tatbestand_agesvg`):** Wer wie in § 9 Abs 1 Z 1 VersG
  verhüllt, an einem öffentlichen Ort (in beiden Lesarten des Ortes) und so, dass die Gesichtszüge nicht mehr erkennbar sind, erfüllt den Tatbestand des § 2 Abs 1 AGesVG, auch ohne die Absicht des VersG.
* **Z 2 des § 9 VersG (Gegenstände mit sich führen) ist keine Verhüllung (`ohne_verhuellung_kein_agesvg_tatbestand`):** Wer nicht verhüllt, erfüllt § 2 AGesVG nicht, unabhängig vom Ort und der Erkennbarkeit.
* **Beide Verbote greifen auseinander (`konkurrenz_beispiele`, `nur_agesvg_ohne_absicht`, `nur_versg_im_geschlossenen_raum`):** Eine Versammlung in einem nicht öffentlichen Raum fällt nur unter das VersG, eine Verhüllung ohne
  Wiedererkennungsabsicht nur unter das AGesVG, die Vermummung bei einer Versammlung auf einer Straße unter beide.
* **Beide verletzt (`konkurrenz_beide_ausschluss_offen`, Allsatz `konkurrenz_beide_allsatz`):** Treffen beide zu, bleibt es bei ‚Ausschluss der Strafdrohungen offen‘ (bei Ausschluss gäbe es nur eine Strafe, sonst nach § 22 Abs 2 VStG beide nebeneinander); das Modell macht daraus nicht ‚nur eines‘ und nicht ‚beide‘.

**Annahmen:** (1) Das Modul vergleicht nur die Tatbestände (Verbotsnorm), nicht die Rechtsfolgen (Verwaltungsstrafe nach § 19 VersG gegenüber § 2 AGesVG). (2) Die Verhüllung nach § 9 Abs 1 Z 1 VersG und die nach § 2 AGesVG wird
als dieselbe Tatsache (Gesichtszüge durch Kleidung oder andere Gegenstände verhüllt oder verborgen) gelesen; die Wortlaute stimmen in diesem Teil überein.

## Nicht modelliert

* Die Strafen und das Verfahren nach dem VersG im Einzelnen (siehe `VersG.Ordnung`), die Rechtsfolge der Kumulation nach § 22 Abs 2 VStG (nur zitiert), die Frage, ob sich beide Strafdrohungen ausschließen (Spezialität von § 9 VersG gegenüber § 2 AGesVG, Konsumtion).
* § 9 Abs 2 VersG (Festnahme, gelinderes Mittel) und die Ausnahmen des § 2 Abs 2 AGesVG im Rahmen einer Versammlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 AGesVG mit § 9 Abs 1 Z 1 VersG (Verhüllungsverbot und Vermummungsverbot bei Versammlungen, Beide verletzt, Ausschluss der Strafdrohungen offen) | `versg_z1_tatbestand_agesvg`, `ohne_verhuellung_kein_agesvg_tatbestand`, `konkurrenz_beide_ausschluss_offen`, `nur_agesvg_ohne_absicht`

namespace AustrianLawLean.AGesVG.Versammlung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AGesVG.Verhuellungsverbot
open AustrianLawLean.VersG.Ordnung (Vermummung)

/-- Der Sachverhalt einer Vermummung nach § 9 Abs 1 Z 1 VersG als Sachverhalt des § 2 AGesVG: Verhüllt die Person, ist das Mittel Kleidung oder Gegenstand, sonst wird nichts verhüllt;
    Ort, Erkennbarkeit und religiöse Konnotation kommen hinzu (das VersG kennt sie nicht). -/
def ausVermummung (v : Vermummung) (ort : Ort) (nichtMehrErkennbar : Wertung) (religioes : Bool) : Tat :=
  { ort := ort, mittel := if v.verhuellt then .kleidungOderGegenstand else .keines, nichtMehrErkennbar := nichtMehrErkennbar,
    religioeseKonnotation := religioes }

/-- Wie die beiden Verbote zusammentreffen. -/
inductive Konkurrenz where
  /-- Keines der beiden Verbote ist verletzt. -/
  | keinVerbot
  /-- Nur das Vermummungsverbot der Versammlung (§ 9 VersG). -/
  | nurVersammlungsverbot
  /-- Nur das Verhüllungsverbot (§ 2 AGesVG). -/
  | nurVerhuellungsverbot
  /-- Beide sind verletzt. § 22 Abs 2 VStG ordnet für einander nicht ausschließende Strafdrohungen die Kumulation an („so sind die Strafen nebeneinander zu verhängen“);
      offen ist nur, ob sich die beiden Strafdrohungen ausschließen (Spezialität, Konsumtion). -/
  | beideVerletztAusschlussOffen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus den Wertungen ‚Verstoß gegen § 9 VersG‘ und ‚Verwaltungsübertretung nach § 2 AGesVG‘ das Zusammentreffen. -/
def konkurrenz : Wertung → Wertung → Konkurrenz
  | .nein, .nein => .keinVerbot
  | .ja, .nein => .nurVersammlungsverbot
  | .nein, .ja => .nurVerhuellungsverbot
  | .ja, .ja => .beideVerletztAusschlussOffen
  | _, _ => .offen

/-- Das Zusammentreffen für einen Sachverhalt: der Verstoß nach § 9 Abs 1 VersG (`Vermummung.verstoss`) und die Verwaltungsübertretung nach § 2 AGesVG über beide Lesarten (`verwaltungsuebertretungW`). Das Absehen nach
    § 9 Abs 3 VersG (die Gefährdung) geht nicht ein. -/
def konkurrenzFuer (v : Vermummung) (t : Tat) (lage : Ausnahmegrund → Wertung) : Konkurrenz :=
  konkurrenz v.verstoss (verwaltungsuebertretungW t lage)

/-- Die religiöse Konnotation geht unverändert in den Sachverhalt ein. -/
theorem aus_vermummung_religioes (v : Vermummung) (ort : Ort) (e : Wertung) (r : Bool) :
    (ausVermummung v ort e r).religioeseKonnotation = r := rfl

/-- **Satz (Brücke zum VersG):** Wer verhüllt ist (wie in § 9 Abs 1 Z 1 VersG), an einem öffentlichen Ort, und dessen Gesichtszüge nicht mehr erkennbar sind,
    erfüllt den Tatbestand des § 2 Abs 1 AGesVG, gleichgültig, ob er die Absicht des § 9 Abs 1 Z 1 VersG hat, und unabhängig von religiöser Konnotation. -/
theorem versg_z1_tatbestand_agesvg (v : Vermummung) (hv : v.verhuellt = true)
    (ort : Ort) (ho : oeffentlichW ort = .ja) (r : Bool) :
    tatbestand (ausVermummung v ort .ja r) = .ja := by
  exact tatbestand_hinreichend _ (by simpa [ausVermummung] using ho) (by simp [ausVermummung, hv]) rfl

/-- **Satz (kein Verhüllen, kein Tatbestand):** Wer nicht verhüllt (auch wenn er nach Z 2 des § 9 Abs 1 VersG Gegenstände mit sich führt), erfüllt § 2 AGesVG nicht, an keinem Ort. -/
theorem ohne_verhuellung_kein_agesvg_tatbestand (v : Vermummung) (hv : v.verhuellt = false) (ort : Ort) (e : Wertung) (r : Bool) :
    tatbestand (ausVermummung v ort e r) = .nein := by
  apply ohne_mittel_kein_tatbestand
  simp [ausVermummung, hv]

/-- **Satz:** Eine Verhüllung ohne die Absicht, die Wiedererkennung zu verhindern (feststehend nicht), verstößt nicht gegen § 9 VersG; liegt zugleich der Tatbestand des § 2 AGesVG vor und
    gibt es keinen Grund des Abs 2, trifft nur das AGesVG zu (beide Lesarten einig). -/
theorem nur_agesvg_ohne_absicht :
    let v : Vermummung := { verhuellt := true, umWiedererkennungZuVerhindern := .nein }
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    konkurrenzFuer v t (fun _ => .nein) = .nurVerhuellungsverbot := by decide

/-- **Satz:** Eine Vermummung bei einer Versammlung in einem Raum, der kein öffentlicher Ort ist, verstößt nur gegen § 9 VersG. -/
theorem nur_versg_im_geschlossenen_raum :
    let v : Vermummung := { verhuellt := true, umWiedererkennungZuVerhindern := .ja }
    let t : Tat := ⟨⟨.staendig, .nein, false⟩, .kleidungOderGegenstand, .ja, false⟩
    konkurrenzFuer v t (fun _ => .nein) = .nurVersammlungsverbot := by decide

/-- **Satz:** Vermummung bei einer Versammlung auf einer Straße (öffentlicher Ort), Gesichtszüge nicht erkennbar, kein Grund des Abs 2: beide Verbote; ob sich die Strafdrohungen ausschließen, ist offen (sonst Kumulation nach § 22 Abs 2 VStG). -/
theorem konkurrenz_beide_ausschluss_offen :
    let v : Vermummung := { verhuellt := true, umWiedererkennungZuVerhindern := .ja }
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    konkurrenzFuer v t (fun _ => .nein) = .beideVerletztAusschlussOffen := by decide

/-- **Satz (Brücke, Allsatz):** Für jede Vermummung mit Absicht, die an einem öffentlichen Ort bei nicht erkennbaren Gesichtszügen begangen wird und für die kein Grund des Abs 2 vorliegt, treffen beide Verbote zu. -/
theorem konkurrenz_beide_allsatz (v : Vermummung) (hv : v.verhuellt = true) (ha : v.umWiedererkennungZuVerhindern = .ja) (ort : Ort)
    (ho : oeffentlichW ort = .ja) (r : Bool) :
    konkurrenzFuer v (ausVermummung v ort .ja r) (fun _ => .nein) = .beideVerletztAusschlussOffen := by
  have ht := versg_z1_tatbestand_agesvg v hv ort ho r
  have hv9 : v.verstoss = .ja := by
    unfold Vermummung.verstoss
    simp [hv, ha, Wertung.ofBool, Wertung.und, Wertung.oder]
  have hw : verwaltungsuebertretungW (ausVermummung v ort .ja r) (fun _ => .nein) = .ja := by
    have h1 : pruefung gruendeWortlaut (ausVermummung v ort .ja r) (fun _ => .nein) = .verwaltungsuebertretung :=
      kein_grund_verwaltungsuebertretung _ ht
    have h2 : pruefung gruendeVfgh (ausVermummung v ort .ja r) (fun _ => .nein) = .verwaltungsuebertretung := by
      unfold pruefung
      rw [ht]
      rfl
    unfold verwaltungsuebertretungW pruefungLesarten
    rw [h1, h2]
    rfl
  unfold konkurrenzFuer
  rw [hv9, hw]
  rfl

/-- Beispiele: alle Ausgänge von `konkurrenz` an den Wertungen. -/
theorem konkurrenz_beispiele :
    konkurrenz .nein .nein = .keinVerbot ∧ konkurrenz .ja .nein = .nurVersammlungsverbot ∧ konkurrenz .nein .ja = .nurVerhuellungsverbot ∧
    konkurrenz .ja .ja = .beideVerletztAusschlussOffen ∧ konkurrenz .offen .nein = .offen ∧ konkurrenz .ja .offen = .offen := by decide

end AustrianLawLean.AGesVG.Versammlung
