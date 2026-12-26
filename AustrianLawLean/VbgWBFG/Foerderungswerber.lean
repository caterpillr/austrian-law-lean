import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Wohnbauförderungsgesetz (WFG 1989): Förderungswerber, Voraussetzungen, Erneuerung und Wohnbeihilfe (§§ 3, 4, 10, 15, 16)

Fassung: RIS, Landesrecht Vorarlberg, Wohnbauförderungsgesetz, LGBl. Nr. 31/1989, zuletzt geändert durch LGBl. Nr. 4/2022
(Gesetzesnummer 20000363), Fassung vom 14. Dezember 2026. Der Verwaltungsgerichtshof zitiert es als „WFG Vlbg 1989“.
Die Dokumentnummern der zitierten Bestimmungen: § 3 (`LVB40004992`), § 4 (`LVB40004993`), § 10 (`LVB40033014`),
§ 15 (`LVB40033015`), § 16 (`LVB40005007`). § 24 (Wohnbauförderungsbeitrag, `LVB40033348`) steht im Modul
`AustrianLawLean/WFBG/Wohnbaufoerderungsbeitrag.lean` und wird hier nicht geprüft. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 3 Abs 2 (`LVB40004992`, Auszug):** „Die Förderung ist zu gewähren a) natürlichen Personen, welche die österreichische
  Staatsbürgerschaft besitzen oder nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen sind,
  1. zur Errichtung oder zum Ersterwerb von Eigenheimen, 2. zur Errichtung oder zum Ersterwerb von Eigentumswohnungen für den
  Eigenbedarf, 3. zur Errichtung oder zum Ersterwerb von Mietwohnungen, […] b) Gemeinden zur Errichtung und zum Ersterwerb von
  Mietwohnungen und zur Errichtung von Wohnheimen, […]“
* **§ 4 Abs 1 (`LVB40004993`, Auszug):** „Eine Förderung von Wohnraum (§ 3 Abs. 2) darf nur gewährt werden, wenn der
  Förderungswerber nachweist a) die gesicherte Finanzierung, […] c) die Berechtigung zur Bauausführung nach den baurechtlichen
  Vorschriften, […] e) das Eigentum oder das Baurecht am Baugrundstück.“
* **§ 4 Abs 2 (`LVB40004993`):** „Natürlichen Personen darf eine Förderung nur gewährt werden, wenn a) sie den geförderten Wohnraum
  zur Deckung ihres ständigen, dringenden Wohnbedarfes benötigen, und b) ihr monatliches Haushaltseinkommen die festgelegten Grenzen
  (§ 18 Abs. 1 lit. e) nicht übersteigt. Dies gilt nicht für Förderungen zur Errichtung und zum Ersterwerb von Mietwohnungen.“
* **§ 10 Abs 1 lit a und e (`LVB40033014`, Auszug):** „Eine Förderung darf nur für die Erneuerung von Wohnraum in Wohnhäusern
  gewährt werden, a) deren Baubewilligung im Zeitpunkt der Antragstellung mindestens 20 Jahre zurückliegt, […] e) die nicht im
  Eigentum des Bundes oder des Landes stehen, es sei denn, der Mieter sucht um eine Förderung für seine Wohnung an.“
* **§ 10 Abs 2 (`LVB40033014`):** „Eigentümer und Mieter, welche die geförderte Wohnung selbst bewohnen, können Förderungen nur
  erhalten, wenn sie die österreichische Staatsbürgerschaft besitzen oder nach dem Recht der Europäischen Union oder aufgrund eines
  Staatsvertrages gleichzustellen sind und das monatliche Haushaltseinkommen die festgelegten Grenzen (§ 18 Abs. 1 lit. e) nicht
  übersteigt.“
* **§ 15 (`LVB40033015`):** „Wird der Eigentümer oder Mieter von Wohnraum, den er zur Deckung seines ständigen, dringenden
  Wohnbedarfs benötigt, durch den Wohnungsaufwand unzumutbar belastet, hat ihm das Land Wohnbeihilfe zu gewähren, sofern er die
  österreichische Staatsbürgerschaft besitzt oder nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages
  gleichzustellen ist.“
* **§ 16 Abs 1 bis 3 (`LVB40005007`):** „(1) Die Wohnbeihilfe hat dem Unterschiedsbetrag zwischen dem anrechenbaren und dem
  zumutbaren Wohnungsaufwand zu entsprechen. (2) […] (3) Der zumutbare Wohnungsaufwand ist in einem Hundertsatz des
  Haushaltseinkommens festzusetzen, wobei die Zahl der im gemeinsamen Haushalt lebenden Personen und sonstige besonders
  berücksichtigungswürdige Umstände angemessen zu berücksichtigen sind (§ 18 Abs. 1 lit. j).“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur --suchworte "Wohnbauförderungsgesetz Vorarlberg" --gericht Lvwg` (5 Treffer,
keiner mit einer Norm des Wohnbauförderungsgesetzes unter den Normen; die Treffer betreffen die Grundsteuerbefreiung und
andere Landesgesetze) und beim `Vwgh` (1 Treffer). Der Treffer des `Vwgh`:
**VwGH Ra 2017/01/0013 (6. 11. 2018, ECLI:AT:VWGH:2018:RA2017010013.L07)**, zu §§ 15 ff des hier modellierten Gesetzes „WFG Vlbg 1989“ in
früherer Fassung (Wohnbeihilferichtlinien 2009 bis 2015): »Bei der Wohnbeihilfe handelt es sich demnach um keine Sozialhilfeleistung, zumal sie - anders als die Leistungen zur Sicherung des Wohnbedarfs im Sinne des § 4 Abs. 1 lit b iVm § 5 Abs. 2 Vbg. Mindestsicherungsgesetz - nicht der Befriedigung des existenziellen Wohnbedarfs Hilfsbedürftiger dient« (Auszug). Das ist eine
Einordnung, die über den Gesetzeswortlaut hinausgeht. Sie gilt für die Wohnbeihilfe nach den Richtlinien des jeweiligen Jahres
und ist im Modell nicht verwendet, sondern nur als Quelle des Befunds zur Wohnbeihilfe genannt.

## Befunde

* **Neubau (Eigenheim, Eigentumswohnung, Mietwohnung): Eigentum oder Baurecht und Finanzierung sind feststehende Voraussetzungen**
  (`neubau_ohne_grund_nein`, `neubau_ohne_finanzierung_nein`): Fehlt eine davon, ist das Ergebnis `nein`, auch wenn die Einkommensfrage
  offen ist. **Für natürliche Personen** gilt dasselbe für die Staatsbürgerschaft oder Gleichstellung
  (`neubau_ohne_staatsbuerger_nein`, für jeden Neubau, nicht nur für das Eigenheim).
* **Die Einkommensgrenze gilt nicht für Mietwohnungen** (`mietwohnung_ohne_einkommensgrenze`, Lesart zu Bedarf:
  `lesarten_mietwohnung_bedarf`): § 4 Abs 2 Satz 2 nimmt die
  Errichtung und den Ersterwerb von Mietwohnungen aus. Bei Eigenheimen und Eigentumswohnungen bleibt die Grenze, die
  Verordnung (§ 18 Abs 1 lit e) legt sie fest; das Modell führt sie als Wertung.
* **Erneuerung: 20 Jahre seit der Baubewilligung, scharf** (`erneuerung_20_jahre`): Mit 19 Jahren ist die Erneuerung nach § 10
  Abs 1 lit a ausgeschlossen, mit 20 Jahren nicht mehr. Wer die Wohnung selbst bewohnt, braucht nach Abs 2 Staatsbürgerschaft (oder
  Gleichstellung) und die Einkommensgrenze; wer nicht selbst bewohnt, braucht beides nicht; ein Haus des Bundes oder des Landes
  schließt aus (`erneuerung_abs2`).
* **Wohnbeihilfe nimmt bei gleichem Hundertsatz mit dem Einkommen ab** (`wohnbeihilfe_fallend`): Die Höhe ist der Unterschiedsbetrag
  zwischen anrechenbarem und zumutbarem Wohnungsaufwand (§ 16 Abs 1). Der zumutbare Aufwand ist ein Hundertsatz des Einkommens
  (§ 16 Abs 3). **Annahme:** ein einheitlicher Hundertsatz (`prozent` ist im Satz fest); § 16 Abs 3 lässt den Hundertsatz von Haushaltsgröße
  und besonderen Umständen abhängen, ein gestaffelter Satz ist damit nicht ausgeschlossen. Unter dieser Annahme heißt mehr Einkommen
  nie mehr Beihilfe. Die Beihilfe ist null, wenn der zumutbare Aufwand den anrechenbaren erreicht (`wohnbeihilfe_nie_negativ`, Entfaltung
  der abgeschnittenen Subtraktion).
* **Quelle zur Wohnbeihilfe: VwGH Ra 2017/01/0013 (oben, im Modell nicht verwendet):** Die Wohnbeihilfe ist dort keine
  Sozialhilfeleistung (Wortlaut oben in »…«). Das Modell zieht daraus nichts; es prüft die Mindestsicherung nicht.
* **Die Beihilfe ist scharf am Hundertsatz** (`zumutbar_beispiel`): Bei 25 % zumutbarem Aufwand und 120 000 Cent Einkommen
  sind es 30 000 Cent zumutbar, der Rest bis zum anrechenbaren Aufwand ist die Beihilfe.

## Nicht modelliert

* Die Verordnung nach § 18 Abs 1 (Einkommensgrenzen lit e, Hundertsatz lit j, Kostenobergrenzen lit c, energetische
  Mindestanforderungen lit d, anrechenbare Nutzfläche lit i): Das Modell führt die Grenze und den Hundertsatz als Eingabe.
* § 3 Abs 3 (Ersterwerb): hier nicht; siehe `VbgWBFG.Antragsberechtigung`.
* § 3 Abs 2 lit a Z 4 und Z 5 (Errichtung von Wohnungen durch Zu-, Ein- und Umbauten, Wohnungserweiterungen): sind kein `Vorhaben` des Modells und
  nicht modelliert (die Erneuerung nach § 10 ist ein anderes Vorhaben).
* § 3 Abs 2 lit b bis f (welche Vorhaben Gemeinden, Bauvereinigungen, Unternehmungen und juristische Personen gefördert bekommen):
  nicht modelliert; für sie ist ein Neubau ohne feststehenden Ausschluss `offen` (`anderer_neubau_offen`).
* § 4 Abs 1 lit b bis d (Kostenobergrenzen, Bauausführung, energetische Mindestanforderungen): Das Modell prüft nur die
  Finanzierung, das Eigentum und den Bedarf; die übrigen Voraussetzungen sind Eingaben, die das Modell nicht prüft.
* Die Förderarten (Kredit, Zuschuss zum Schuldendienst, Einmalzuschuss) nach § 3 Abs 1 und § 11: nicht modelliert.
* §§ 5 bis 9, 11 bis 14, 17 bis 23 (Kreditbedingungen, Rückforderung, Endabrechnung, Verfahren, Datenschutz, Beirat): nicht
  modelliert.
* § 15 (Voraussetzungen der Wohnbeihilfe: Staatsbürgerschaft oder Gleichstellung, ständiger dringender Wohnbedarf, unzumutbare Belastung):
  nicht modelliert; `wohnbeihilfeHoehe` rechnet nur den Unterschiedsbetrag nach § 16 Abs 1 und 3.
* § 10 Abs 1 lit b bis d (Flächenwidmung, wirtschaftliche Vertretbarkeit, Bedarf bei der Erneuerung): nicht modelliert; ein `ja` für die
  Erneuerung sagt nur, dass lit a, lit e und die Abs 2 Voraussetzungen erfüllt sind.
* Die Gleichstellung nach dem Recht der Europäischen Union und Staatsverträgen (§ 3 Abs 2 lit a, § 15): eine Tatsache im Modell.

## Lesarten

* **Lesart: Die Wohnbeihilfe wird ganzzahlig gerechnet.** Der zumutbare Aufwand `prozent * einkommen / 100` wird abgerundet, die
  Beihilfe entsprechend aufgerundet (ein Cent Unterschied bei gebrochenen Beträgen). Das Gesetz sagt nichts über Rundung.
* **Lesart: „Dies gilt nicht für Förderungen zur Errichtung und zum Ersterwerb von Mietwohnungen.“ (§ 4 Abs 2 Satz 2) nimmt beide Voraussetzungen des Abs 2 aus, Bedarf und
  Einkommen.** Das Modell liest den Satz auf den ganzen Abs 2 bezogen; nach dem Wortlaut kann man auch nur lit b gemeint sehen,
  dann verlangte die Mietwohnung weiterhin den dringenden Bedarf. Die Staatsbürgerschaft nach § 3 Abs 2 lit a gilt in jedem Fall.
* **Lesart: „Eigenbedarf“ und „Eigenheim“ in § 3 Abs 2 Z 2 sind Begriffe ohne Definition im Gesetz.** Das Modell nimmt sie als
  Tatsachen. Eine Auslegung dieser Begriffe ist nicht geprüft.
* **Lesart: Die Wohnbeihilfe ist eine Rechnung nach § 16 Abs 1.** Das Gesetz ordnet den Unterschiedsbetrag selbst an; das Modell
  nimmt an, dass der Unterschiedsbetrag nie unter null liegt (die Beihilfe wird nicht negativ). Ob die Verwaltung so rechnet,
  ist nicht geprüft.

-/

-- Modultabelle: §§ 3, 4, 10, 15, 16 Wohnbauförderungsgesetz Vorarlberg, VwGH Ra 2017/01/0013 | `mietwohnung_ohne_einkommensgrenze`, `erneuerung_20_jahre`, `wohnbeihilfe_fallend`

namespace AustrianLawLean.VbgWBFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer die Förderung beantragt: eine natürliche Person (§ 3 Abs 2 lit a, § 4 Abs 2) oder ein anderer Förderungswerber
    (Gemeinde, gemeinnützige Bauvereinigung, Unternehmung, juristische Person; § 3 Abs 2 lit b bis f). -/
inductive Werber where
  /-- Natürliche Person. -/
  | natuerlichePerson
  /-- Ein anderer Förderungswerber, dessen Voraussetzungen das Modell nicht gesondert prüft. -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Förderart nach § 3 Abs 2 Z 1 bis 3 und § 10 (Erneuerung). -/
inductive Vorhaben where
  /-- § 3 Abs 2 lit a Z 1: Errichtung oder Ersterwerb eines Eigenheims. -/
  | eigenheim
  /-- § 3 Abs 2 lit a Z 2: Eigentumswohnung für den Eigenbedarf. -/
  | eigentumswohnung
  /-- § 3 Abs 2 lit a Z 3: Mietwohnung (Einkommensgrenze entfällt nach § 4 Abs 2 Satz 2). -/
  | mietwohnung
  /-- § 10: Erneuerung von Wohnraum in einem bestehenden Wohnhaus. -/
  | erneuerung
  deriving DecidableEq, Repr

/-- Ein Förderfall. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. `haushaltseinkommenInGrenze` ist eine Wertung, weil
    die Grenze nach § 18 Abs 1 lit e in der Verordnung steht. -/
structure Fall where
  werber : Werber
  vorhaben : Vorhaben
  /-- § 3 Abs 2 lit a, § 10 Abs 2: österreichische Staatsbürgerschaft oder Gleichstellung. -/
  staatsbuergerOderGleichgestellt : Bool
  /-- § 4 Abs 1 lit a: gesicherte Finanzierung. -/
  finanzierungGesichert : Bool
  /-- § 4 Abs 1 lit e: Eigentum oder Baurecht am Baugrundstück (bei Erneuerung: Eigentum am Wohnhaus). -/
  eigentumOderBaurecht : Bool
  /-- § 4 Abs 2 lit a: ständiger, dringender Wohnbedarf. -/
  bedarfDringend : Bool
  /-- § 10 Abs 1 lit a: Jahre seit der Baubewilligung im Zeitpunkt der Antragstellung. -/
  baubewilligungJahre : Nat
  /-- § 10 Abs 1 lit e: nicht im Eigentum des Bundes oder des Landes (oder der Mieter sucht selbst um Förderung an). -/
  nichtBundOderLandEigentum : Bool
  /-- § 4 Abs 2 lit b und § 18 Abs 1 lit e: monatliches Haushaltseinkommen innerhalb der Verordnungsgrenze. -/
  haushaltseinkommenInGrenze : Wertung
  /-- § 10 Abs 2: Eigentümer oder Mieter bewohnen die geförderte Wohnung selbst (sonst gelten die Anforderungen des
      Abs 2 bei der Erneuerung nicht). -/
  selbstBewohnt : Bool
  deriving Repr

/-- § 4 Abs 2 Satz 2: Für Mietwohnungen entfällt die Einkommensgrenze (lit b). -/
def einkommensgrenzeGilt (f : Fall) : Bool :=
  match f.vorhaben with
  | .mietwohnung => false
  | _ => true

/-- Feststehende Ausschlüsse eines Neubaus (§ 3 Abs 2 lit a, § 4 Abs 1 lit a und e, § 4 Abs 2 lit a) für natürliche Personen. -/
def neubauFeststehendAusgeschlossen (f : Fall) : Bool :=
  !f.finanzierungGesichert || !f.eigentumOderBaurecht ||
    (f.werber = .natuerlichePerson &&
      (!f.staatsbuergerOderGleichgestellt || (f.vorhaben ≠ .mietwohnung && !f.bedarfDringend)))

/-- § 10: Erneuerung ist ausgeschlossen, wenn die Baubewilligung weniger als 20 Jahre zurückliegt oder das Wohnhaus dem Bund
    oder dem Land gehört (lit a und e). -/
def erneuerungFeststehendAusgeschlossen (f : Fall) : Bool :=
  decide (f.baubewilligungJahre < 20) || !f.nichtBundOderLandEigentum

/-- Ergebnis für die Förderung nach den hier modellierten Voraussetzungen. Feststehende Ausschlüsse ergeben `nein`, bevor die
    Einkommensgrenze (eine Verordnungsfrage) zählt (`feststehend schlägt offen`). Ist die Einkommensgrenze nicht zu prüfen,
    ist das Ergebnis `ja`, sobald die feststehenden Voraussetzungen erfüllt sind. Für andere Förderungswerber ist ein Neubau ohne
    feststehenden Ausschluss `offen`, weil § 3 Abs 2 lit b bis f jedem von ihnen nur bestimmte Vorhaben erlaubt (etwa Unternehmungen
    nur Dienstnehmerwohnungen) und das Modell diese Zuordnung nicht kennt (nicht modelliert heißt nicht `ja`). Ein `ja` heißt nur,
    dass die modellierten Voraussetzungen erfüllt sind (§ 4 Abs 1 lit b bis d und § 10 Abs 1 lit b bis d sind nicht geprüft). -/
def ergebnis (f : Fall) : Wertung :=
  match f.vorhaben with
  | .erneuerung =>
    if erneuerungFeststehendAusgeschlossen f then .nein
    else if !f.selbstBewohnt then .ja
    else if !f.staatsbuergerOderGleichgestellt then .nein
    else f.haushaltseinkommenInGrenze
  | _ =>
    if neubauFeststehendAusgeschlossen f then .nein
    else
      match f.werber with
      | .anderer => .offen
      | .natuerlichePerson => if einkommensgrenzeGilt f then f.haushaltseinkommenInGrenze else .ja

/-! ## Wohnbeihilfe (§ 15, § 16) -/

/-- § 16 Abs 3: zumutbarer Wohnungsaufwand als Hundertsatz (in Prozent, ganzzahlig) des Haushaltseinkommens, in Cent. -/
def zumutbarerAufwand (prozent einkommen : Nat) : Nat :=
  prozent * einkommen / 100

/-- § 16 Abs 1: Unterschiedsbetrag zwischen anrechenbarem und zumutbarem Wohnungsaufwand; nie negativ (Lesart). -/
def wohnbeihilfeHoehe (anrechenbar prozent einkommen : Nat) : Nat :=
  anrechenbar - zumutbarerAufwand prozent einkommen

/-! ## Beispiele (Nicht-Leerheit, beide Seiten jeder Grenze) -/

/-- Eine Person kauft ein Eigenheim, Staatsbürgerin, mit gesicherter Finanzierung, eigenem Grund, dringendem Bedarf; die
    Einkommensgrenze ist eingehalten. -/
def beispielEigenheim : Fall :=
  { werber := .natuerlichePerson, vorhaben := .eigenheim, staatsbuergerOderGleichgestellt := true,
    finanzierungGesichert := true, eigentumOderBaurecht := true, bedarfDringend := true,
    baubewilligungJahre := 0, nichtBundOderLandEigentum := true, haushaltseinkommenInGrenze := .ja,
    selbstBewohnt := true }

/-- Wie `beispielEigenheim`, aber ohne Staatsbürgerschaft oder Gleichstellung: `nein`, egal wie die Einkommensgrenze ausfällt. -/
def beispielEigenheimOhneStaatsbuerger : Fall :=
  { beispielEigenheim with staatsbuergerOderGleichgestellt := false, haushaltseinkommenInGrenze := .offen }

/-- Wie `beispielEigenheim`, aber die Einkommensgrenze ist offen (Verordnung nicht geprüft). -/
def beispielEigenheimOffen : Fall :=
  { beispielEigenheim with haushaltseinkommenInGrenze := .offen }

/-- Eine Person errichtet eine Mietwohnung; die Einkommensgrenze entfällt (§ 4 Abs 2 Satz 2), obwohl sie überschritten ist (`.nein`). -/
def beispielMietwohnungOhneGrenze : Fall :=
  { beispielEigenheim with vorhaben := .mietwohnung, haushaltseinkommenInGrenze := .nein }

/-- Wie `beispielMietwohnungOhneGrenze`, aber ohne dringenden Bedarf (Lesart zu § 4 Abs 2 Satz 2: Bedarf entfällt mit). -/
def beispielMietwohnungOhneBedarf : Fall :=
  { beispielMietwohnungOhneGrenze with bedarfDringend := false }

/-- Erneuerung mit 19 Jahren seit der Baubewilligung: noch nicht zulässig. -/
def beispielErneuerung19 : Fall :=
  { beispielEigenheim with vorhaben := .erneuerung, baubewilligungJahre := 19 }

/-- Erneuerung mit genau 20 Jahren seit der Baubewilligung: die Grenze wird erreicht. -/
def beispielErneuerung20 : Fall :=
  { beispielErneuerung19 with baubewilligungJahre := 20 }

/-! ## Sätze -/

/-- Feststehend schlägt offen: fehlt die Staatsbürgerschaft oder Gleichstellung, ist jeder Neubau (Eigenheim, Eigentumswohnung,
    Mietwohnung) einer natürlichen Person `nein`. -/
theorem neubau_ohne_staatsbuerger_nein (f : Fall) (h1 : f.werber = .natuerlichePerson)
    (h2 : f.vorhaben ≠ .erneuerung) (h3 : f.staatsbuergerOderGleichgestellt = false) : ergebnis f = .nein := by
  unfold ergebnis neubauFeststehendAusgeschlossen
  cases hv : f.vorhaben <;> simp_all

/-- Feststehend schlägt offen: ohne gesicherte Finanzierung (§ 4 Abs 1 lit a) ist jeder Neubau `nein`, auch bei offener Einkommensfrage. -/
theorem neubau_ohne_finanzierung_nein (f : Fall) (h2 : f.vorhaben ≠ .erneuerung)
    (h3 : f.finanzierungGesichert = false) : ergebnis f = .nein := by
  unfold ergebnis neubauFeststehendAusgeschlossen
  cases hv : f.vorhaben <;> simp_all

/-- Feststehend schlägt offen: ohne Eigentum oder Baurecht (§ 4 Abs 1 lit e) gibt es für einen Neubau (jeden Werber) kein `ja`
    und kein `offen`, sondern `nein`. -/
theorem neubau_ohne_grund_nein (f : Fall) (h2 : f.vorhaben ≠ .erneuerung)
    (h3 : f.eigentumOderBaurecht = false) : ergebnis f = .nein := by
  unfold ergebnis neubauFeststehendAusgeschlossen
  cases hv : f.vorhaben <;> simp_all

/-- Mietwohnungen einer natürlichen Person: die Einkommensgrenze entfällt, das Ergebnis ist nicht von ihr abhängig. -/
theorem mietwohnung_ohne_einkommensgrenze (f : Fall) (hw : f.werber = .natuerlichePerson) (h : f.vorhaben = .mietwohnung)
    (h1 : neubauFeststehendAusgeschlossen f = false) : ergebnis f = .ja := by
  unfold ergebnis
  simp [h, hw, h1, einkommensgrenzeGilt]

/-- Andere Förderungswerber (§ 3 Abs 2 lit b bis f): ohne feststehenden Ausschluss ist ein Neubau `offen`, nicht `ja`, weil das
    Modell nicht prüft, ob das Vorhaben zu dem Werber passt (etwa eine Unternehmung und eine Mietwohnung, lit d). -/
theorem anderer_neubau_offen (f : Fall) (hw : f.werber = .anderer) (h : f.vorhaben ≠ .erneuerung)
    (h1 : neubauFeststehendAusgeschlossen f = false) : ergebnis f = .offen := by
  unfold ergebnis
  cases hv : f.vorhaben <;> simp_all

/-- Lesart zu § 4 Abs 2 Satz 2 (Mietwohnung): Das Modell nimmt Bedarf und Einkommen aus, das Ergebnis ist `ja` auch ohne dringenden
    Bedarf. In der engen Lesart (nur lit b ausgenommen) bliebe der Bedarf Voraussetzung; `bedarfFehltEngeLesart` zeigt den Unterschied. -/
def bedarfFehltEngeLesart (f : Fall) : Bool :=
  f.vorhaben == .mietwohnung && !f.bedarfDringend

theorem lesarten_mietwohnung_bedarf :
    ergebnis beispielMietwohnungOhneBedarf = .ja ∧ bedarfFehltEngeLesart beispielMietwohnungOhneBedarf = true ∧
    bedarfFehltEngeLesart beispielMietwohnungOhneGrenze = false ∧
    bedarfFehltEngeLesart { beispielEigenheim with bedarfDringend := false } = false := by
  decide

/-- Eigenheim und Eigentumswohnung brauchen den dringenden Bedarf (§ 4 Abs 2 lit a): ohne ihn `nein`, auch bei eingehaltener Grenze. -/
theorem eigentum_braucht_bedarf :
    ergebnis { beispielEigenheim with bedarfDringend := false } = .nein ∧
    ergebnis { beispielEigenheim with vorhaben := .eigentumswohnung, bedarfDringend := false } = .nein := by
  decide

/-- § 10 Abs 1 lit a: Mit 19 Jahren seit der Baubewilligung ist die Erneuerung nicht zulässig, mit 20 Jahren schon. -/
theorem erneuerung_20_jahre :
    ergebnis beispielErneuerung19 = .nein ∧ erneuerungFeststehendAusgeschlossen beispielErneuerung20 = false := by
  decide

/-- Erneuerung (§ 10 Abs 2): Wer die Wohnung selbst bewohnt, braucht Staatsbürgerschaft (oder Gleichstellung) und die Einkommensgrenze (Wertung);
    wer sie nicht selbst bewohnt, braucht beides nicht (`ja`); ein Haus des Bundes oder des Landes (lit e) schließt aus. -/
theorem erneuerung_abs2 :
    ergebnis { beispielErneuerung20 with selbstBewohnt := false, staatsbuergerOderGleichgestellt := false, haushaltseinkommenInGrenze := .nein } = .ja ∧
    ergebnis { beispielErneuerung20 with staatsbuergerOderGleichgestellt := false } = .nein ∧
    ergebnis beispielErneuerung20 = .ja ∧
    ergebnis { beispielErneuerung20 with haushaltseinkommenInGrenze := .offen } = .offen ∧
    ergebnis { beispielErneuerung20 with haushaltseinkommenInGrenze := .nein } = .nein ∧
    ergebnis { beispielErneuerung20 with nichtBundOderLandEigentum := false, selbstBewohnt := false } = .nein := by
  decide

/-- Die Zumutbarkeit ist ein Hundertsatz, exakt: 25 % von 120 000 Cent sind 30 000 Cent, die Beihilfe bei 50 000 Cent
    anrechenbarem Aufwand sind 20 000 Cent. -/
theorem zumutbar_beispiel : zumutbarerAufwand 25 120000 = 30000 ∧ wohnbeihilfeHoehe 50000 25 120000 = 20000 := by
  decide

/-- Wohnbeihilfe nimmt bei festem Hundertsatz `prozent` mit dem Einkommen nie zu (§ 16 Abs 1 und 3): mehr Einkommen, nie mehr
    Beihilfe. Die Annahme eines einheitlichen Hundertsatzes steht im Befund. -/
theorem wohnbeihilfe_fallend (anrechenbar prozent e1 e2 : Nat) (h : e1 ≤ e2) :
    wohnbeihilfeHoehe anrechenbar prozent e2 ≤ wohnbeihilfeHoehe anrechenbar prozent e1 := by
  unfold wohnbeihilfeHoehe zumutbarerAufwand
  have hz : prozent * e1 / 100 ≤ prozent * e2 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left prozent h)
  omega

/-- Entfaltung der abgeschnittenen Subtraktion (keine Gesetzesaussage über § 15 hinaus): Ist der zumutbare Aufwand größer als
    der anrechenbare, ist die Beihilfe null. -/
theorem wohnbeihilfe_nie_negativ (anrechenbar prozent e : Nat) (h : anrechenbar ≤ zumutbarerAufwand prozent e) :
    wohnbeihilfeHoehe anrechenbar prozent e = 0 := by
  unfold wohnbeihilfeHoehe
  omega

/-- Nicht-Leerheit der Ausgänge: `ja`, `nein` und `offen` kommen je vor. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ergebnis beispielEigenheim = .ja ∧ ergebnis beispielEigenheimOhneStaatsbuerger = .nein ∧
      ergebnis beispielEigenheimOffen = .offen := by
  decide

end AustrianLawLean.VbgWBFG.Foerderungswerber
