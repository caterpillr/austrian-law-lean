import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Ansprüche der überlassenen Arbeitskraft (§ 10 AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 10 (`NOR40235198`). Kündigungsfristen im Allgemeinen: `AngG.Arbeitsvertrag`.

Zitate:
* **§ 10 Abs 1 AÜG:** „Die Arbeitskraft hat Anspruch auf ein angemessenes, ortsübliches Entgelt, das
  mindestens einmal monatlich auszuzahlen und schriftlich abzurechnen ist. Normen der kollektiven
  Rechtsgestaltung, denen der Überlasser unterworfen ist, bleiben unberührt. Bei der Beurteilung der
  Angemessenheit ist für die Dauer der Überlassung auf das im Beschäftigerbetrieb vergleichbaren
  Arbeitnehmern für vergleichbare Tätigkeiten zu zahlende kollektivvertragliche oder gesetzlich
  festgelegte Entgelt Bedacht zu nehmen.“ (Sätze 4 und 5 über sonstige verbindliche Bestimmungen
  nicht zitiert.)
* **§ 10 Abs 1a Satz 1 AÜG:** „Werden Arbeitnehmer für mehr als vier Jahre an einen Beschäftiger, der
  seinen Arbeitnehmern eine Leistungszusage im Sinne des § 2 Z 1 des Betriebspensionsgesetzes (BPG),
  BGBl. Nr. 282/1990, erteilt hat, überlassen, so gilt der Beschäftiger nach Ablauf des vierten
  Jahres ab diesem Zeitpunkt für die weitere Dauer der Überlassung als Arbeitgeber der überlassenen
  Arbeitnehmer im Sinne des BPG, sofern nicht eine gleichwertige Vereinbarung des Überlassers für
  die überlassenen Arbeitnehmer besteht.“
* **§ 10 Abs 2 AÜG:** „Ist die Arbeitskraft nachweislich zur Leistung bereit und kann sie nicht oder
  nur unter dem vereinbarten Ausmaß beschäftigt werden, gebührt das Entgelt auf Basis der
  vereinbarten Arbeitszeit. War das tatsächliche Beschäftigungsausmaß der Arbeitskraft während der
  letzten 13 Wochen überwiegend höher als die vereinbarte Arbeitszeit, so gebührt durch 14 Tage
  Entgelt nach dem Durchschnitt der letzten 13 Wochen. Dies gilt nicht, wenn für die Dauer eines von
  vornherein mit einem bestimmten Kalendertag befristeten Beschäftigungsverhältnisses mit dem
  Arbeitnehmer eine längere als die ursprünglich vorgesehene Arbeitszeit vereinbart wird.“
* **§ 10 Abs 3 AÜG:** „Während der Überlassung gelten für die überlassene Arbeitskraft die im
  Beschäftigerbetrieb für vergleichbare Arbeitnehmer gültigen gesetzlichen, kollektivvertraglichen
  sowie sonstigen im Beschäftigerbetrieb geltenden verbindlichen Bestimmungen allgemeiner Art, die
  sich auf Aspekte der Arbeitszeit und des Urlaubs beziehen.“
* **§ 10 Abs 4 AÜG:** „Die Vergleichbarkeit ist nach der Art der Tätigkeit und der Dauer der
  Beschäftigung im Betrieb des Beschäftigers sowie der Qualifikation der Arbeitskraft für diese
  Tätigkeit zu beurteilen.“
* **§ 10 Abs 5 Satz 1 AÜG:** „Bei Kündigung des Vertrages zwischen Arbeitskraft und Überlasser ist
  eine Kündigungsfrist von 14 Tagen einzuhalten, sofern nicht durch Gesetz, Normen der kollektiven
  Rechtsgestaltung oder Arbeitsvertrag eine längere Frist festgesetzt ist.“ Satz 2: „Durch
  Kollektivvertrag können von § 1159 des Allgemeinen bürgerlichen Gesetzbuches (ABGB), JGS Nr.
  946/1811, abweichende Regelungen festgelegt werden.“
* **§ 10 Abs 6 Satz 1 AÜG:** „Der Beschäftiger hat der überlassenen Arbeitskraft Zugang zu den
  Wohlfahrtseinrichtungen und -maßnahmen in seinem Betrieb unter den gleichen Bedingungen wie seinen
  eigenen Arbeitskräften zu gewähren, es sei denn, eine unterschiedliche Behandlung ist aus
  sachlichen Gründen gerechtfertigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §10 Abs1" --gericht Justiz` am 4. Dezember 2026.
* **RS0050789** (OGH, `ECLI:AT:OGH0002:1991:RS0050789`): „Für die Dauer der Überlassung ist auf das an
  Arbeitnehmer des Beschäftigerbetriebes für vergleichbare Arbeiten zu zahlende kollektivvertragliche
  Mindestentgelt Bedacht zu nehmen (sofern dieses höher ist als das Grundentgelt).“ Das ist die
  Grundlage von `mindestentgelt`.
* **RS0129354** (OGH, `ECLI:AT:OGH0002:2014:RS0129354`): „Unter ‚kollektivvertraglichem Entgelt‘ nach
  § 10 Abs 1 Satz 3 AÜG ist nur das kollektivvertragliche Mindestentgelt zu verstehen. Diese Bestimmung
  sieht für die Dauer der Überlassung keine Angleichung an die im Beschäftigerbetrieb gezahlten
  überkollektivvertraglichen Ist‑Löhne vor.“ Deshalb nimmt `mindestentgelt` keinen Ist-Lohn auf.
* **RS0050699** (OGH, `ECLI:AT:OGH0002:1991:RS0050699`): „Für das überlassungsunabhängige Grundentgelt
  ist in erster Linie ein auf den Überlasserbetrieb anzuwendender Kollektivvertrag (nach Satz 2) und
  nur, wenn ein solcher nicht besteht, das angemessene und ortsübliche Entgelt (nach Satz 1)
  maßgeblich.“ Das Grundentgelt ist hier ein Parameter.
* **RS0134862** (OGH, `ECLI:AT:OGH0002:2024:RS0134862`): § 10 Abs 1 Satz 1 sei richtlinienkonform so
  auszulegen, dass ihm „der allgemeine arbeitsrechtliche Entgeltbegriff zugrunde liegt“. Das Modell
  rechnet nur mit einem Stundenentgelt und wertet den Entgeltbegriff nicht aus.

## Befunde

* **Mindestentgelt (`mindestentgelt_ge_grundentgelt`, `mindestentgelt_ge_kv_beschaeftiger`):** Das
  Entgelt während der Überlassung darf nie unter das Grundentgelt des Überlassers und nie unter das
  kollektivvertragliche Mindestentgelt des Beschäftigerbetriebs fallen (Modell: Maximum der beiden,
  je Stunde in Cent; kein Kollektivvertrag ist hier abgelegt, beide Werte sind Parameter).
* **Ist-Löhne zählen nicht (`mindestentgelt_genuegt`):** Das Mindestentgelt der Leiharbeitskraft bestimmen
  nur Grundentgelt und kollektivvertragliches Mindestentgelt; zahlt der Beschäftiger seinen Leuten
  mehr, erhöht das den Anspruch nach § 10 Abs 1 nicht (RS0129354, Modell ohne Ist-Lohn als Eingabe).
* **Ohne Auftrag kein Verdienstentgang (`entgeltstunden_nie_unter_vereinbart`):** Bei Nichtbeschäftigung
  gebühren nie weniger Stunden als vereinbart; bei überwiegend höherem Beschäftigungsausmaß in den
  letzten 13 Wochen für 14 Tage der Durchschnitt (Modell: ganze Wochenstunden, die Prüfung
  „überwiegend höher“ ist ein Parameter).
* **14 Tage Mindestfrist, KV kann ABGB verdrängen (`kuendigungsfrist_mindestens_14_tage`,
  `kv_kann_gesetzliche_frist_unterschreiten`):** Der Überlasser darf einer Arbeiterin nie kürzer als
  mit 14 Tagen kündigen; die Frist nach § 1159 ABGB (hier: `AngG.Arbeitsvertrag.gesetzlicheAgFrist`,
  sechs Wochen im ersten Dienstjahr) gilt nur, wenn ein Kollektivvertrag nicht abweicht (§ 10 Abs 5
  Satz 2). Dann bleibt ein Kollektivvertrag mit zum Beispiel 14 Tagen wirksam.
* **Vier Jahre (`bpg_ab_dem_fuenften_jahr`):** Die Pensionskassenpflicht des Beschäftigers beginnt erst
  nach Ablauf des vierten Jahres der Überlassung und nur mit Leistungszusage und ohne gleichwertige
  Vereinbarung des Überlassers.

**Annahmen:** Geld in Cent je Stunde; Zeiten in ganzen Wochenstunden bzw. Monaten; Vergleichbarkeit
(§ 10 Abs 4) und die sonstigen verbindlichen Bestimmungen sind Parameter der Aufrufer.

## Nicht modelliert

* Die Höhe der Kollektivverträge (kein Kollektivvertrag im RIS), die Beurteilung der Vergleichbarkeit
  nach Art der Tätigkeit, Dauer und Qualifikation (§ 10 Abs 4), Satz 4 und 5 des Abs 1 (sonstige
  verbindliche Bestimmungen), monatliche Auszahlung und schriftliche Abrechnung.
* Die Ausnahme in Abs 2 Satz 3 für kalendermäßig befristete Verhältnisse nur als Bool-Parameter;
  Beitragsleistungen nach dem BPG im Einzelnen (Abs 1a Satz 2 bis 5); die Anwendung der ABGB-Frist
  auf Angestellte und freie Dienstnehmer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Entgelt

/-- § 10 Abs 1 Satz 2 und 3 AÜG mit RS0050789: Das Mindestentgelt je Stunde (in Cent) während der
    Überlassung ist das Größere aus dem überlassungsunabhängigen Grundentgelt (Kollektivvertrag des
    Überlassers oder ortsübliches Entgelt) und dem kollektivvertraglichen Mindestentgelt vergleichbarer
    Arbeitnehmer im Beschäftigerbetrieb (`none`: für diese gibt es keines). Der tatsächlich im
    Beschäftigerbetrieb gezahlte Ist-Lohn geht nicht ein (RS0129354). -/
def mindestentgelt (grundentgelt : Nat) (kvBeschaeftiger : Option Nat) : Nat :=
  match kvBeschaeftiger with
  | none => grundentgelt
  | some kv => max grundentgelt kv

/-- § 10 Abs 1 AÜG: Das gezahlte Entgelt (Cent je Stunde) erreicht das Mindestentgelt. -/
def entgeltAngemessen (gezahlt grundentgelt : Nat) (kvBeschaeftiger : Option Nat) : Bool :=
  decide (mindestentgelt grundentgelt kvBeschaeftiger ≤ gezahlt)

theorem mindestentgelt_ge_grundentgelt (g : Nat) (kv : Option Nat) : g ≤ mindestentgelt g kv := by
  cases kv <;> simp only [mindestentgelt] <;> omega

theorem mindestentgelt_ge_kv_beschaeftiger (g kv : Nat) : kv ≤ mindestentgelt g (some kv) := by
  simp only [mindestentgelt]; omega

/-- Das Mindestentgelt wächst mit dem Grundentgelt und dem Beschäftiger-Kollektivvertrag. -/
theorem mindestentgelt_monoton (g g' kv kv' : Nat) (hg : g ≤ g') (hk : kv ≤ kv') :
    mindestentgelt g (some kv) ≤ mindestentgelt g' (some kv') := by
  simp only [mindestentgelt]; omega

/-- Satz zu RS0129354: Das Mindestentgelt wird von Grundentgelt und Beschäftiger-Kollektivvertrag
    allein bestimmt (kein Ist-Lohn als Eingabe). Wer genau das Mindestentgelt zahlt, zahlt
    angemessen, auch wenn der Beschäftiger seinen Leuten überkollektivvertraglich mehr zahlt. -/
theorem mindestentgelt_genuegt (g kv : Nat) :
    entgeltAngemessen (mindestentgelt g (some kv)) g (some kv) = true := by
  simp [entgeltAngemessen]

/-- Arbeitsstunden je Woche, nach denen das Entgelt bei Nichtbeschäftigung am `tag`-ten Tag (ab 1)
    gebührt (§ 10 Abs 2 AÜG). Regel: die vereinbarte Arbeitszeit. Hat das tatsächliche
    Beschäftigungsausmaß in den letzten 13 Wochen überwiegend darüber gelegen (`ueberwiegendHoeher`),
    gebührt durch 14 Tage der Durchschnitt, außer bei kalendermäßig befristetem Verhältnis mit längerer
    vereinbarter Arbeitszeit (Satz 3). -/
def entgeltstunden (vereinbart durchschnitt13 tag : Nat) (ueberwiegendHoeher befristetLaenger : Bool) :
    Nat :=
  if ueberwiegendHoeher && !befristetLaenger && tag ≤ 14 then max vereinbart durchschnitt13
  else vereinbart

/-- Satz zu § 10 Abs 2: Es gebühren nie weniger Stunden als vereinbart. -/
theorem entgeltstunden_nie_unter_vereinbart (v d t : Nat) (h b : Bool) :
    v ≤ entgeltstunden v d t h b := by
  unfold entgeltstunden
  split <;> simp [Nat.le_max_left]

/-- Nach den 14 Tagen gebührt wieder die vereinbarte Arbeitszeit. -/
theorem entgeltstunden_nach_14_tagen (v d t : Nat) (h b : Bool) (ht : 14 < t) :
    entgeltstunden v d t h b = v := by
  unfold entgeltstunden
  have : ¬ (t ≤ 14) := by omega
  simp [this]

/-- Nicht-Leerheit: 20 vereinbarte Stunden, 30 Stunden im Schnitt der letzten 13 Wochen (überwiegend
    höher): Am 10. Tag gebühren 30, am 15. Tag 20; mit befristeter Verlängerung der Arbeitszeit
    (Satz 3) gleich 20. -/
example :
    entgeltstunden 20 30 10 true false = 30 ∧
    entgeltstunden 20 30 15 true false = 20 ∧
    entgeltstunden 20 30 10 true true = 20 ∧
    entgeltstunden 20 30 10 false false = 20 := by decide

/-- § 10 Abs 5 AÜG: Kündigungsfrist in Tagen für die Kündigung des Vertrags zwischen Arbeitskraft und
    Überlasser (der Wortlaut nennt keine Partei; das Modell rechnet mit der Arbeitgeberfrist des
    Überlassers). Mindestens 14 Tage; länger, wenn Gesetz,
    Kollektivvertrag oder Arbeitsvertrag es verlangen. `gesetzlich` ist die Frist nach Gesetz; sie ist
    0 zu setzen, wenn ein Kollektivvertrag nach Satz 2 vom ABGB abweicht (der Kollektivvertrag
    ersetzt sie dann durch `kollektivvertrag`). -/
def kuendigungsfristTage (gesetzlich kollektivvertrag arbeitsvertrag : Nat) : Nat :=
  max 14 (max gesetzlich (max kollektivvertrag arbeitsvertrag))

/-- Satz zu § 10 Abs 5: Weniger als 14 Tage gibt es nie. -/
theorem kuendigungsfrist_mindestens_14_tage (g k a : Nat) : 14 ≤ kuendigungsfristTage g k a := by
  simp only [kuendigungsfristTage]; omega

/-- Die gesetzliche Arbeitgeberfrist für Arbeiter im ersten Dienstjahr ist 6 Wochen (42 Tage), siehe
    `AngG.Arbeitsvertrag.gesetzlicheAgFrist`. Gilt sie (kein abweichender Kollektivvertrag), ist die
    14-Tage-Frist nie ausschlaggebend; weicht ein Kollektivvertrag (Satz 2) ab und sieht 14 Tage vor,
    genügen 14 Tage. -/
theorem kv_kann_gesetzliche_frist_unterschreiten :
    (AngG.Arbeitsvertrag.gesetzlicheAgFrist .arbeiter 0).inTagen = 42 ∧
    kuendigungsfristTage (AngG.Arbeitsvertrag.gesetzlicheAgFrist .arbeiter 0).inTagen 0 0 = 42 ∧
    kuendigungsfristTage 0 14 0 = 14 ∧
    kuendigungsfristTage 0 0 0 = 14 := by decide

/-- § 10 Abs 1a Satz 1 AÜG: Der Beschäftiger gilt als Arbeitgeber im Sinn des BPG, wenn die
    Überlassung länger als vier Jahre (48 Monate) dauert, er eine Leistungszusage erteilt hat und
    keine gleichwertige Vereinbarung des Überlassers besteht. Die Wirkung beginnt nach Ablauf des vierten
    Jahres. -/
def beschaeftigerAlsArbeitgeberBpg (ueberlassungMonate : Nat) (leistungszusage gleichwertig : Bool) :
    Bool :=
  decide (48 < ueberlassungMonate) && leistungszusage && !gleichwertig

/-- Satz zu § 10 Abs 1a: Bis zum Ablauf von 48 Monaten nie, und ohne Leistungszusage nie. -/
theorem bpg_ab_dem_fuenften_jahr (m : Nat) (l g : Bool) :
    (m ≤ 48 → beschaeftigerAlsArbeitgeberBpg m l g = false) ∧
    (beschaeftigerAlsArbeitgeberBpg m false g = false) := by
  refine ⟨fun h => ?_, by simp [beschaeftigerAlsArbeitgeberBpg]⟩
  have : ¬ (48 < m) := by omega
  simp [beschaeftigerAlsArbeitgeberBpg, this]

/-- Nicht-Leerheit: Fünf Jahre Überlassung, Leistungszusage, keine gleichwertige Vereinbarung ergibt
    `true`; drei Jahre oder eine gleichwertige Vereinbarung `false`. -/
example :
    beschaeftigerAlsArbeitgeberBpg 60 true false = true ∧
    beschaeftigerAlsArbeitgeberBpg 36 true false = false ∧
    beschaeftigerAlsArbeitgeberBpg 60 true true = false := by decide

/-- Gegenstände, die § 10 Abs 3 und Abs 1 AÜG regeln. -/
inductive Gegenstand where
  | arbeitszeit
  | urlaub
  | entgelt
  | sonstiges
  deriving DecidableEq, Repr

/-- Welche Ordnung für den Gegenstand maßgebend ist. -/
inductive Massgeblich where
  /-- Die im Beschäftigerbetrieb für vergleichbare Arbeitnehmer geltenden Bestimmungen
      (§ 10 Abs 3). -/
  | beschaeftigerbetrieb
  /-- Mindestens das Entgelt nach § 10 Abs 1 (`mindestentgelt`). -/
  | mindestensAbs1
  /-- Von § 10 nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 10 Abs 3 und 1 AÜG: Arbeitszeit und Urlaub richten sich nach dem Beschäftigerbetrieb, das Entgelt
    nach Abs 1; alles andere regelt § 10 nicht. -/
def massgeblich : Gegenstand → Massgeblich
  | .arbeitszeit => .beschaeftigerbetrieb
  | .urlaub => .beschaeftigerbetrieb
  | .entgelt => .mindestensAbs1
  | .sonstiges => .nichtGeregelt

/-- § 10 Abs 6 AÜG: Der Beschäftiger darf den Zugang zu den Wohlfahrtseinrichtungen nur beschränken,
    wenn eine unterschiedliche Behandlung aus sachlichen Gründen gerechtfertigt ist. -/
def zugangsbeschraenkungZulaessig (sachlichGerechtfertigt : Bool) : Bool := sachlichGerechtfertigt

/-- Nicht-Leerheit der Zuordnung und von Abs 6 (beide Ausgänge). -/
example :
    massgeblich .arbeitszeit = .beschaeftigerbetrieb ∧ massgeblich .entgelt = .mindestensAbs1 ∧
    massgeblich .sonstiges = .nichtGeregelt ∧
    zugangsbeschraenkungZulaessig true = true ∧ zugangsbeschraenkungZulaessig false = false := by
  decide

/-- Nicht-Leerheit zu `mindestentgelt`: Grundentgelt 1500 Cent, Beschäftiger-Kollektivvertrag
    1800 Cent je Stunde. Mindestens 1800; 1700 gezahlt ist zu wenig, 1800 genügt; ohne
    Beschäftiger-Kollektivvertrag gilt das Grundentgelt. -/
example :
    mindestentgelt 1500 (some 1800) = 1800 ∧
    entgeltAngemessen 1700 1500 (some 1800) = false ∧
    entgeltAngemessen 1800 1500 (some 1800) = true ∧
    mindestentgelt 1500 none = 1500 := by decide

end AustrianLawLean.AUeG.Entgelt
