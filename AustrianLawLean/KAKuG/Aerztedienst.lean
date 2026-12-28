import AustrianLawLean.KAKuG.Versorgungsstufen

/-!
# Wann im Spital Ärzte und Fachärzte da sein müssen (§ 8 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 8 (`NOR40260604`).

* **Immer ein Arzt:** Ärztliche Hilfe muss im Spital jederzeit sofort erreichbar sein. Nach der Rechtsprechung muss dafür ständig ein Arzt im Haus sein.
* **Fachärzte:** Welche Fächer auch nachts im Haus sein müssen, hängt von der Größe des Spitals ab. In einem Standardspital genügt nachts ein Facharzt aus Anästhesie, Chirurgie, Innerer Medizin oder Unfallchirurgie. Die anderen Fächer müssen auf Abruf bereit sein (Rufbereitschaft).
* **Ambulatorien nur für Therapie:** Hier genügt es unter mehreren Bedingungen, dass ein Arzt jederzeit erreichbar ist. Bis 28. März 2024 galt das nur für physikalische Therapie.
* **Behandlung:** Erlaubt sind nur anerkannte Methoden. Für neue Methoden gilt § 8c.
* **Ausbildung:** Die Ausbildungskommission der Ärztekammer darf in Ausbildungsspitäler hinein und die Unterlagen zur Ausbildung einsehen.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 8 gilt in dieser Fassung seit 29. März 2024. Für die neue Regel zu Ambulatorien hatten die Länder sechs Monate Zeit (§ 65b Abs 16). Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §8`. Zwei weitere Treffer des VwGH betreffen andere Fragen.

* **VwGH 31. 7. 2020, Ra 2020/11/0086:** Abs 1 Z 1 verlangt die dauernde Anwesenheit eines Arztes, auch in selbständigen Ambulatorien. Die Ausnahme der Z 8 galt damals nur für physikalische Therapie. Der Gesetzgeber hat sie danach erweitert und in der Begründung auf diese Entscheidung verwiesen (Antrag 3867/A, XXVII. GP). Der Grundsatz gilt weiter, die Aussage zu Z 8 ist überholt.
* **VwGH 4. 5. 2023, Ra 2022/11/0207:** Die Anforderung ist eine sanitäre Vorschrift nach § 60. Der Umfang der ärztlichen Anwesenheit zählt zugleich zu den Voraussetzungen der Betriebsbewilligung.
* **OGH RS0133608** (2 Ob 49/21a, 2 Ob 57/23f): Der Patient hat aus dem Behandlungsvertrag ein Recht auf Behandlung nach anerkannten Methoden.

## Zweifel

* **„vorübergehend im Wochenend- und Feiertagsdienst“:** In großen Spitälern genügt Rufbereitschaft am Wochenende nur vorübergehend. Wie lange das ist, sagt das Gesetz nicht. Die Funktionen verlangen dafür eine Wertung.
* **Wochenklinik:** Z 6 verweist auf die Rufbereitschaft nach Z 3 und 4 und lässt außerhalb der Öffnungszeiten die Anwesenheit entfallen, wenn die Weiterbetreuung gesichert ist. Ob dann noch eine Rufbereitschaft nötig ist, sagt Z 6 nicht klar. Ohne sie ist das Ergebnis `offen`.
* **Kleine Einheiten während der Öffnungszeit:** Z 5 und 7 erlauben den Verzicht nur außerhalb der Öffnungszeiten. Das Modell schließt daraus, dass der Facharzt sonst da sein muss.
* **Neue Methoden:** Abs 2 erlaubt nur anerkannte Methoden, § 8c regelt aber die Anwendung neuer Methoden. Wie beides zusammenpasst, sagt das Gesetz nicht. Eine neue Methode nach Befassung der Ethikkommission ist deshalb `offen`. Offen ist auch, ob das Spital die Beurteilung der Kommission abwarten muss.

## Nicht modelliert

* @nicht-modelliert 10010285/p8/abs1/z2/satz2: „gebotene Anzahl“ von Fachärzten, keine Zahl.
* @nicht-modelliert 10010285/p8/abs1/z9: Fortbildung „im erforderlichen Ausmaß“, kein Maß.
* @nicht-modelliert 10010285/p8/abs1/z10: Ausbildung der Turnusärzte in anerkannten Ausbildungsstätten. Was dazu gehört, regelt das Ärztegesetz.
* @nicht-modelliert 10010285/p8/abs3: Der Träger muss dafür sorgen, dass Aufklärung und Einwilligung möglich sind. Ob eine Behandlung ohne Einwilligung strafbar ist, regelt § 110 StGB.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 KAKuG: Wann Ärzte und Fachärzte im Spital anwesend sein müssen, Ambulatorien für Therapie, anerkannte Methoden | `standardspital_in_der_nacht`, `therapieambulatorium_ohne_staendigen_arzt`, `nur_anerkannte_methoden`

namespace AustrianLawLean.KAKuG.Aerztedienst

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Fachärzte in Spitälern mit Abteilungen (Abs 1 Z 2 bis 4) -/

/-- Fach, das im Spital gebraucht wird. Die ersten neun nennt Abs 1 Z 3. -/
inductive Fach where
  | anaesthesie
  | chirurgie
  | innereMedizin
  | frauenheilkunde
  | kinderheilkunde
  | neurochirurgie
  | psychiatrie
  | neurologie
  /-- Unfallchirurgie oder Orthopädie und Traumatologie. -/
  | unfallchirurgie
  /-- Anderes Fach. `akuteKomplikationen`: Wegen akuter Komplikationen muss ein Facharzt anwesend sein. -/
  | anderes (akuteKomplikationen : Wertung)
  deriving DecidableEq, Repr

/-- Zeit des Dienstes. -/
inductive Dienstzeit where
  | tag
  | nacht
  /-- `voruebergehend`: Die Rufbereitschaft am Wochenende oder Feiertag ist nur vorübergehend. -/
  | wochenendeOderFeiertag (voruebergehend : Wertung)
  deriving DecidableEq, Repr

/-- Wie ein Fach besetzt ist. -/
inductive Besetzung where
  | anwesend
  | rufbereitschaft
  | niemand
  deriving DecidableEq, Repr

/-- Darf ein sonstiges Fach in Schwerpunkt- und Zentralspitälern zu dieser Zeit auf Rufbereitschaft umstellen (Abs 1 Z 2 Satz 3, Z 3)? -/
def rufzeit : Dienstzeit → Wertung
  | .tag => .nein
  | .nacht => .ja
  | .wochenendeOderFeiertag voruebergehend => voruebergehend

/-- Abs 1 Z 2 bis 4: Ist ein einzelnes Fach, das im Spital gebraucht wird, ausreichend besetzt? Für Standardspitäler kommt `dienstplanGenuegt` dazu.
    * @key 10010285/p8/abs1/z2/satz1
    * @key 10010285/p8/abs1/z2/satz3
    * @key 10010285/p8/abs1/z3 -/
def fachGenuegt (stufe : Versorgungsstufen.Stufe) (zeit : Dienstzeit) (fach : Fach) : Besetzung → Wertung
  | .anwesend => .ja
  | .niemand => .nein
  | .rufbereitschaft =>
    match stufe, fach with
    | .standard, _ => ofBool (zeit != .tag)
    | .schwerpunkt, .anderes _ => rufzeit zeit
    | .zentral, .anderes akut => akut.nicht.und (rufzeit zeit)
    | _, _ => .nein

/-- Fächer, von denen in einem Standardspital nachts, am Wochenende und am Feiertag ein Facharzt im Haus sein muss (Abs 1 Z 4). -/
def notfallfach : Fach → Bool
  | .anaesthesie | .chirurgie | .innereMedizin | .unfallchirurgie => true
  | _ => false

/-- Abs 1 Z 2 bis 4: Genügt der Dienstplan? `plan` enthält jedes Fach, das im Spital gebraucht wird. `ja` heißt: Jedes Fach ist besetzt. Ob genug Fachärzte da sind, prüft das Modell nicht.
    * @key 10010285/p8/abs1/satz1
    * @key 10010285/p8/abs1/z4 -/
def dienstplanGenuegt (stufe : Versorgungsstufen.Stufe) (zeit : Dienstzeit) (plan : List (Fach × Besetzung)) : Wertung :=
  let einzeln := plan.foldr (fun e w => (fachGenuegt stufe zeit e.1 e.2).und w) .ja
  if stufe = .standard ∧ zeit ≠ .tag then einzeln.und (ofBool (plan.any fun e => notfallfach e.1 && e.2 == .anwesend)) else einzeln

/-- **Standardspital in der Nacht:** Ein Facharzt aus einem der vier Notfallfächer im Haus genügt, wenn die übrigen Fächer auf Abruf sind. Eine Frauenärztin allein genügt nicht, und am Tag genügt Rufbereitschaft nicht. -/
theorem standardspital_in_der_nacht :
    [Fach.anaesthesie, .chirurgie, .innereMedizin, .unfallchirurgie].all (fun f => dienstplanGenuegt .standard .nacht [(f, .anwesend), (.frauenheilkunde, .rufbereitschaft)] == .ja) = true ∧
    dienstplanGenuegt .standard .nacht [(.chirurgie, .rufbereitschaft), (.frauenheilkunde, .anwesend)] = .nein ∧
    dienstplanGenuegt .standard .nacht [(.chirurgie, .anwesend), (.frauenheilkunde, .niemand)] = .nein ∧
    dienstplanGenuegt .standard .tag [(.chirurgie, .anwesend), (.frauenheilkunde, .rufbereitschaft)] = .nein ∧
    dienstplanGenuegt .standard .tag [(.frauenheilkunde, .anwesend)] = .ja := by decide

/-- **Wochenende im Standardspital:** Die Rufbereitschaft muss dort nicht vorübergehend sein. -/
theorem standardspital_am_wochenende :
    dienstplanGenuegt .standard (.wochenendeOderFeiertag .nein) [(.innereMedizin, .anwesend), (.kinderheilkunde, .rufbereitschaft)] = .ja ∧
    dienstplanGenuegt .standard (.wochenendeOderFeiertag .nein) [(.innereMedizin, .rufbereitschaft)] = .nein := by decide

/-- **Große Spitäler:** Die neun Fächer der Z 3 müssen in Schwerpunkt- und Zentralspitälern auch nachts im Haus sein. -/
theorem neun_faecher_rund_um_die_uhr :
    [Fach.anaesthesie, .chirurgie, .innereMedizin, .frauenheilkunde, .kinderheilkunde, .neurochirurgie, .psychiatrie, .neurologie, .unfallchirurgie].all (fun f =>
      dienstplanGenuegt .schwerpunkt .nacht [(f, .rufbereitschaft)] == .nein && dienstplanGenuegt .zentral .nacht [(f, .rufbereitschaft)] == .nein && dienstplanGenuegt .zentral .nacht [(f, .anwesend)] == .ja) = true := by decide

/-- **Andere Fächer in großen Spitälern:** Nachts genügt Rufbereitschaft, am Wochenende nur vorübergehend. Im Zentralspital gilt das nicht für Fächer, die wegen akuter Komplikationen im Haus sein müssen. -/
theorem andere_faecher_auf_abruf :
    fachGenuegt .schwerpunkt .nacht (.anderes .ja) .rufbereitschaft = .ja ∧
    fachGenuegt .zentral .nacht (.anderes .ja) .rufbereitschaft = .nein ∧
    fachGenuegt .zentral .nacht (.anderes .nein) .rufbereitschaft = .ja ∧
    fachGenuegt .zentral .tag (.anderes .nein) .rufbereitschaft = .nein ∧
    fachGenuegt .schwerpunkt .tag (.anderes .nein) .rufbereitschaft = .nein ∧
    fachGenuegt .schwerpunkt (.wochenendeOderFeiertag .nein) (.anderes .nein) .rufbereitschaft = .nein ∧
    fachGenuegt .zentral (.wochenendeOderFeiertag .offen) (.anderes .nein) .rufbereitschaft = .offen := by decide

/-! ## Kleine Einheiten (Abs 1 Z 5 bis 7) -/

/-- Kleine Einheit ohne volle Abteilung. -/
inductive Einheit where
  | fachschwerpunkt
  /-- Wochenklinik an einem anderen Standort. -/
  | wochenklinik
  /-- Tagesklinik an einem anderen Standort. -/
  | tagesklinik
  deriving DecidableEq, Repr

/-- Abs 1 Z 5 bis 7: Darf auf die dauernde Anwesenheit von Fachärzten verzichtet werden? `weiterbetreuung`: Die Partner- oder Mutterabteilung übernimmt bei Bedarf Patienten, die noch nicht entlassen sind. Sie ist immer sicherzustellen, bei der Wochenklinik ist sie Bedingung für den Verzicht. Ist die Einheit geschlossen, sagt Abs 1 zur Anwesenheit nichts.
    * @key 10010285/p8/abs1/z5
    * @key 10010285/p8/abs1/z6
    * @key 10010285/p8/abs1/z7 -/
def ohneFacharztImHaus (einheit : Einheit) (zeit : Versorgungsstufen.Zeit) (rufbereitschaft weiterbetreuung : Bool) : Wertung :=
  match zeit, einheit with
  | .geschlossen, _ => .offen
  | .oeffnungszeit, .wochenklinik => if rufbereitschaft then .offen else .nein
  | .oeffnungszeit, _ => .nein
  | .nurBetriebszeit, .wochenklinik => if !weiterbetreuung then .nein else if rufbereitschaft then .ja else .offen
  | .nurBetriebszeit, _ => ofBool rufbereitschaft

/-- **Kleine Einheiten:** Nach dem Ende der Öffnungszeit genügt im Fachschwerpunkt und in der Tagesklinik eine Rufbereitschaft, während der Öffnungszeit nicht. -/
theorem fachschwerpunkt_nach_oeffnungszeit :
    [Einheit.fachschwerpunkt, .tagesklinik].all (fun e => ohneFacharztImHaus e .nurBetriebszeit true false == .ja && ohneFacharztImHaus e .nurBetriebszeit false true == .nein && ohneFacharztImHaus e .oeffnungszeit true true == .nein && ohneFacharztImHaus e .geschlossen true true == .offen) = true := by decide

/-- **Wochenklinik:** Ohne gesicherte Weiterbetreuung darf der Facharzt nicht fehlen. Ohne Rufbereitschaft ist es nicht klar geregelt. -/
theorem wochenklinik_weiterbetreuung :
    ohneFacharztImHaus .wochenklinik .nurBetriebszeit true true = .ja ∧
    ohneFacharztImHaus .wochenklinik .nurBetriebszeit true false = .nein ∧
    ohneFacharztImHaus .wochenklinik .nurBetriebszeit false true = .offen ∧
    ohneFacharztImHaus .wochenklinik .oeffnungszeit true true = .offen ∧
    ohneFacharztImHaus .wochenklinik .oeffnungszeit false true = .nein := by decide

/-! ## Ambulatorien für Therapie (Abs 1 Z 1 und 8) -/

/-- Was für die Ausnahme der Z 8 zählt. -/
structure Haus where
  selbstaendigesAmbulatorium : Bool
  /-- Es bietet nur Therapie durch freiberuflich mögliche nichtärztliche Gesundheitsberufe, daneben höchstens vorbereitende oder begleitende ärztliche Leistungen ohne Eingriff. -/
  nurTherapie : Wertung
  turnusaerzteAusgebildet : Bool
  hilfeJederzeitErreichbar : Bool
  /-- Ein Arzt ist regelmäßig da, sodass die nötigen Anordnungen und die nötige Aufsicht gewährleistet sind. -/
  regelmaessigArztDa : Wertung
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 und 8: Muss ständig ein Arzt im Haus sein? Kleine Einheiten nach Z 5 bis 7 sind hier nicht erfasst.
    * @key 10010285/p8/abs1/z1
    * @key 10010285/p8/abs1/z8 -/
def staendigArztImHaus (h : Haus) : Wertung :=
  nicht (und (ofBool (h.selbstaendigesAmbulatorium && !h.turnusaerzteAusgebildet && h.hilfeJederzeitErreichbar)) (und h.nurTherapie h.regelmaessigArztDa))

/-- Ein Ambulatorium für Physiotherapie oder Logopädie, das alles erfüllt. -/
def therapie : Haus := ⟨true, .ja, false, true, .ja⟩

/-- **Ambulatorium für Therapie:** Es braucht keinen ständigen Arzt im Haus, wenn alle Bedingungen erfüllt sind. Fehlt eine, muss ständig ein Arzt da sein. -/
theorem therapieambulatorium_ohne_staendigen_arzt :
    staendigArztImHaus therapie = .nein ∧
    [{ therapie with selbstaendigesAmbulatorium := false }, { therapie with nurTherapie := .nein }, { therapie with turnusaerzteAusgebildet := true }, { therapie with hilfeJederzeitErreichbar := false }, { therapie with regelmaessigArztDa := .nein }].all (fun h => staendigArztImHaus h == .ja) = true ∧
    staendigArztImHaus { therapie with nurTherapie := .offen } = .offen := by decide

/-! ## Behandlung und Ausbildung (Abs 2 und 4) -/

/-- Methode, nach der behandelt wird. -/
inductive Methode where
  /-- Anerkannte Methode der medizinischen oder zahnmedizinischen Wissenschaft. -/
  | anerkannt
  /-- Neue Methode nach § 8c Abs 3. `kommissionBefasst`: Die Ethikkommission war vorher damit befasst. -/
  | neu (kommissionBefasst : Bool)
  /-- Weder anerkannt noch neu im Sinn des § 8c. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Abs 2 und § 8c Abs 3: Verstößt die Wahl dieser Methode gegen das KAKuG?
    * @key 10010285/p8/abs2 -/
def methodeVerboten : Methode → Wertung
  | .anerkannt => .nein
  | .neu befasst => if befasst then .offen else .ja
  | .sonstige => .ja

/-- **Anerkannte Methoden:** Andere sind im Spital verboten. Eine neue Methode darf jedenfalls nicht ohne die Ethikkommission angewendet werden. -/
theorem nur_anerkannte_methoden :
    methodeVerboten .anerkannt = .nein ∧ methodeVerboten .sonstige = .ja ∧ methodeVerboten (.neu false) = .ja ∧ methodeVerboten (.neu true) = .offen := by decide

/-- Was ein Mitglied der Ausbildungskommission der Ärztekammer verlangt. -/
inductive Verlangen where
  | zutritt
  /-- `turnusaerzte`: Die Unterlagen betreffen die Ausbildung der Turnusärzte. -/
  | unterlagen (turnusaerzte : Bool)
  | auskunft (erforderlich : Wertung)
  deriving DecidableEq, Repr

/-- Abs 4: Muss das Spital es gewähren? `ausbildungsstaette`: Es ist als Ausbildungsstätte oder Lehrambulatorium anerkannt. `aufgabe`: Das Mitglied handelt in Wahrnehmung seiner Aufgaben. Sonst gibt dieser Absatz kein Recht, das Ergebnis ist `offen`.
    * @key 10010285/p8/abs4/satz1
    * @key 10010285/p8/abs4/satz2 -/
def kommissionDarf (ausbildungsstaette aufgabe : Bool) (v : Verlangen) : Wertung :=
  if ausbildungsstaette && aufgabe then
    match v with
    | .zutritt => .ja
    | .unterlagen turnusaerzte => if turnusaerzte then .ja else .offen
    | .auskunft erforderlich => if erforderlich = .ja then .ja else .offen
  else .offen

/-- **Kontrolle der Ausbildung:** Zutritt, Unterlagen zur Ausbildung und nötige Auskünfte muss ein Ausbildungsspital gewähren. Für andere Unterlagen gibt Abs 4 kein Recht. -/
theorem ausbildungskommission :
    [Verlangen.zutritt, .unterlagen true, .auskunft .ja].all (fun v => kommissionDarf true true v == .ja && kommissionDarf false true v == .offen && kommissionDarf true false v == .offen) = true ∧
    kommissionDarf true true (.unterlagen false) = .offen ∧ kommissionDarf true true (.auskunft .nein) = .offen := by decide

end AustrianLawLean.KAKuG.Aerztedienst
