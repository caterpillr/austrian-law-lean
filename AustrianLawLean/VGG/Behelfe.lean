import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verbrauchergewährleistung: Behelfe beim Warenkauf, Preisminderung und Rückzahlung (§§ 12 bis 15, 26 VGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 12 (`NOR40279640`), § 13 (`NOR40279641`), § 14 (`NOR40237875`), § 15 (`NOR40237876`),
§ 26 (`NOR40237887`). § 12 und § 13 haben seit 1. Oktober 2026 eine neue Fassung; bis 30. September 2026 galten
`NOR40237873` (§ 12) und `NOR40237874` (§ 13). Unterschied: § 12 Abs 2a (Information des Verbrauchers vor der Abhilfe
über Wahlrecht und Fristverlängerung) und § 13 Abs 1a (leihweise Ersatzware während der Verbesserung) sowie der
zweite Satz in Abs 2 (Austausch gegen eine überholte Ware auf ausdrückliches Verlangen) sind neu. Die neue Fassung gilt
nach § 29 Abs 4 VGG (`NOR40279642`) für Verträge, die nach dem 30. September 2026 geschlossen werden. Eine künftige
Fassung ab 2027 ist nicht kundgemacht (Stichtag 1. Jänner 2028).

Zitate:
* **§ 12 Abs 2 VGG:** „Der Verbraucher kann – vorbehaltlich der Abs. 3 und 4 – zunächst nur die Herstellung des
  mangelfreien Zustands verlangen. Dabei kann der Verbraucher zwischen Verbesserung (Nachbesserung oder Nachtrag des
  Fehlenden) und Austausch der Ware wählen, es sei denn, die gewählte Abhilfe wäre unmöglich oder für den
  Unternehmer, verglichen mit der anderen Abhilfe, mit einem unverhältnismäßig hohen Aufwand verbunden.“
* **§ 12 Abs 2a VGG:** „Bevor der Unternehmer die Abhilfe erbringt, um den mangelfreien Zustand herzustellen, hat er den
  Verbraucher über dessen Recht, zwischen Verbesserung und Austausch zu wählen, sowie über die mögliche Verlängerung der
  Gewährleistungsfrist nach § 10 Abs. 2a zu informieren.“
* **§ 12 Abs 3 VGG (Satz 1):** „Der Unternehmer kann die Herstellung des mangelfreien Zustands verweigern, wenn ihm
  sowohl die Verbesserung als auch der Austausch unmöglich oder für ihn mit einem unverhältnismäßig hohen Aufwand
  verbunden wären.“
* **§ 12 Abs 4 VGG:** „Das Recht, den Preis zu mindern oder den Vertrag aufzulösen, hat der Verbraucher nur dann, wenn
  1. der Mangel derart schwerwiegend ist, dass eine sofortige Preisminderung oder Vertragsauflösung gerechtfertigt
  ist, 2. der Unternehmer die Herstellung des mangelfreien Zustands – sei es unberechtigt, sei es nach Abs. 3
  berechtigt – verweigert, 3. sich aus den Erklärungen des Unternehmers ergibt oder nach den Umständen offensichtlich
  ist, dass der Unternehmer den mangelfreien Zustand entweder gar nicht oder nicht in angemessener Frist oder nicht
  ohne erhebliche Unannehmlichkeiten für den Verbraucher herstellen wird, 4. der Unternehmer den mangelfreien Zustand
  nicht im Einklang mit § 13 Abs. 2 und 3 hergestellt hat oder den mangelfreien Zustand trotz Ablaufs einer
  angemessenen Frist noch nicht hergestellt hat oder 5. ein Mangel auftritt, obwohl der Unternehmer versucht hat, den
  mangelfreien Zustand herzustellen.“
* **§ 12 Abs 5 VGG:** „Der Verbraucher kann den Vertrag nicht auflösen, wenn der Mangel nur geringfügig ist. Zweifel
  über die Geringfügigkeit des Mangels gehen zu Lasten des Unternehmers.“
* **§ 13 Abs 1 VGG:** „Der Unternehmer hat die Verbesserung oder den Austausch innerhalb einer angemessenen Frist ab dem
  Zeitpunkt, zu dem ihn der Verbraucher vom Mangel verständigt hat, und ohne Kosten oder erhebliche Unannehmlichkeiten
  für den Verbraucher vorzunehmen […]“
* **§ 13 Abs 3 VGG:** „Wenn die Ware vor Hervorkommen des Mangels entsprechend ihrer Art und ihrem Zweck montiert oder
  installiert wurde, so umfasst die Pflicht des Unternehmers zur Herstellung des mangelfreien Zustands bei Austausch und
  erforderlichenfalls auch bei Verbesserung die Entfernung der Ware und die Montage oder Installation der Ersatzware
  oder der verbesserten Ware oder die Übernahme der Kosten dafür.“
* **§ 13 Abs 4 VGG:** „Der Verbraucher schuldet kein Entgelt für den gewöhnlichen Gebrauch einer in der Folge
  ausgetauschten Ware.“
* **§ 14 Abs 2 VGG:** „Die Preisminderung bemisst sich nach dem Verhältnis des Werts der an den Verbraucher übergebenen
  Ware zum Wert der mangelfreien Ware.“
* **§ 15 Abs 2 VGG:** „Ist nur ein Teil der übergebenen Waren mangelhaft, so kann der Verbraucher den Vertrag nur für
  diesen Teil der Waren auflösen. Das gilt nicht, soweit vom Verbraucher vernünftigerweise nicht erwartet werden kann,
  dass er den mangelfreien Teil behält.“
* **§ 15 Abs 3 VGG:** „Nach Auflösung des Vertrags hat der Verbraucher dem Unternehmer die Ware auf dessen Kosten
  zurückzugeben und hat der Unternehmer dem Verbraucher den für die Ware gezahlten Preis zu erstatten. Der Unternehmer
  kann die Rückzahlung verweigern, bis er entweder die Ware wieder zurückerhalten oder ihm der Verbraucher einen
  Nachweis über die Rücksendung der Ware erbracht hat.“
* **§ 26 Abs 1 VGG:** „Wenn der Unternehmer aufgrund einer Preisminderung oder Vertragsauflösung zu einer Rückzahlung an
  den Verbraucher verpflichtet ist, hat er diese kostenfrei und unverzüglich, spätestens jedoch binnen 14 Tagen ab
  Zugang der Preisminderungs- oder Auflösungserklärung zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "VGG §12" --gericht Justiz --text`.
* **OGH RS0134868** (`ECLI:AT:OGH0002:2024:RS0134868`, 4Ob95/24k): „Die Bestimmung des § 12 Abs 5 VGG über die
  Geringfügigkeit eines Mangels entspricht - mit Ausnahme der Zweifelsregel - dem § 932 Abs 4 3. HS ABGB.“
* **OGH RS0134574** (`ECLI:AT:OGH0002:2023:RS0134574`, 9Ob41/23d): „Ein Mangel, der ein schweres Sicherheitsrisiko darstellt
  und die Möglichkeit des Verbrauchers zur bestimmungsgemäßen Verwendung der Sache ernsthaft beeinträchtigt, berechtigt
  zum Umstieg auf die sekundären Gewährleistungsbehelfe.“ Im Modell ist das der Fall von § 12 Abs 4 Z 1 (Feld
  sofortWegenSchwere in `Sekundaergruende`; dass der Mangel „derart schwerwiegend“ ist, bleibt eine Wertung des Gerichts).

## Befunde

* **Auch ein geringfügiger Mangel berechtigt zur Preisminderung, aber nicht zur Auflösung (`geringfuegig_nur_minderung`):**
  Wer bei einem Mangel von geringer Bedeutung den Händler nicht reparieren lässt, kann zwar den Preis mindern,
  aber den Kauf nicht rückgängig machen; im Zweifel gilt der Mangel als nicht geringfügig (`zweifel_zu_lasten_unternehmer`).
* **Zuerst Reparatur oder Austausch, erst dann Geld zurück (`zunaechst_nur_herstellung`):** Ohne einen Grund des Abs 4
  bleibt es bei Verbesserung oder Austausch, und zwar nach Wahl des Verbrauchers, solange keine der beiden unmöglich oder
  unverhältnismäßig aufwendig ist (`wahl_nur_wenn_beide_moeglich`).
* **Die Preisminderung ist ein Verhältnis, keine Differenz (`minderung_monoton`, `minderung_bei_gleichem_wert_null`):** Der
  Verbraucher zahlt den Preis mal Wert der mangelhaften Ware durch Wert der mangelfreien (hier: auf ganze Cent abgerundet,
  also der Abzug auf ganze Cent aufgerundet), und die Minderung wächst, je weniger die Ware wert ist.
* **Beim eingebauten Gerät zahlt der Händler auch den Aus- und Einbau (`montage_kosten_unternehmer`).**
* **Rückzahlung binnen 14 Tagen nach Zugang der Erklärung (`rueckzahlung_frist`).**
* **Der Aufwand ist eine Wertung, kein Wahrheitswert (AP 209c; `waehlbar_monoton_exakt`, `behelfe_offen_beispiel`):**
  Ob die gewählte Abhilfe „unverhältnismäßig“ aufwendig ist (§ 12 Abs 2 Satz 2 im Vergleich, Abs 3 absolut), ist ein
  unbestimmter Rechtsbegriff. Die beiden Felder von `Abhilfelage` sind `Wertung` mit Voreinstellung `offen`; was
  nicht entschieden ist, behauptet das Modell nicht. `behelfeW` gibt je Behelf ja, nein oder offen, `behelfeFeststehend`
  die Behelfe, die feststehen, `behelfeOffen` die, die von der Wertung abhängen. Die Unmöglichkeit bleibt eine Tatsache
  (`Bool`), und sie schlägt eine offene Unverhältnismäßigkeit: Eine unmögliche Abhilfe ist nicht wählbar,
  gleichgültig wie die Aufwandsfrage ausgeht.
* **Auch die Gründe des Abs 4 Z 1 und Z 3 sind Wertungen (AP 209c Gruppe 7; `Sekundaergruende.vorhanden`, `vorhanden_wie_bisher`,
  `vorhanden_monoton_exakt`, `behelfeW_gruende_monoton`, `behelfeW_gruende_exakt`):** „derart schwerwiegend, dass eine sofortige Preisminderung oder
  Vertragsauflösung gerechtfertigt ist“ (Z 1, `sofortWegenSchwere`) und „nach den Umständen offensichtlich ist, dass der Unternehmer
  den mangelfreien Zustand … nicht … herstellen wird“ (Z 3, `offensichtlichErfolglos`) sind unbestimmte Rechtsbegriffe mit
  Würdigung der Umstände; beide waren `Bool := false`, ohne Angabe lieferte `behelfeFeststehend` also still „kein Grund“.
  Jetzt sind sie `Wertung` mit Voreinstellung `offen`. Die Gründe Z 2 (Verweigerung, eine Erklärung des Unternehmers) und Z 5
  (Mangel trotz Versuch) bleiben Tatsachen (`Bool`); Z 4 ist seit Gruppe 8 getrennt (nächster Punkt). `Sekundaergruende.vorhanden` ist jetzt eine `Wertung`
  (Kleene-„oder“ der fünf Gründe): Steht ein Grund fest (etwa die Verweigerung), steht auch das Umsteigen fest, gleichgültig, ob
  Z 1 oder Z 3 offen sind (feststehend schlägt offen). Ohne feststehenden Grund und mit offener Z 1 oder Z 3 sind
  Preisminderung und Auflösung **offen** (`behelfeOffen`), nicht ausgeschlossen. Wo ein Beispiel „keinen Grund“ meint, steht jetzt
  ausdrücklich `keineGruende` (beide Wertungen `nein`).
* **Z 4 ist getrennt: Tatsache und Wertung (AP 209c Gruppe 8, Issue #855; `Sekundaergruende.z4`, `z4_getrennt`,
  `behelfe_z4_getrennt_beispiel`):** Z 4 („nicht im Einklang mit § 13 Abs. 2 und 3 hergestellt … oder … trotz Ablaufs einer
  angemessenen Frist noch nicht hergestellt“) verschmolz in einem `Bool := false` (`nichtOderNichtRechtzeitigHergestellt`) zwei
  Tatsachen mit der Wertung „angemessene Frist“. Jetzt stehen `nichtImEinklangHergestellt` und `nochNichtHergestellt` (Tatsachen)
  und `fristAngemessenAbgelaufen` (Wertung, Voreinstellung `offen`) nebeneinander; Z 4 ist „erster Fall oder (noch nicht
  hergestellt und angemessene Frist abgelaufen)“ in Kleene-Logik. Dass die Herstellung „im Einklang mit § 13 Abs 2 und 3“
  war, behandelt das Modell als Tatsache, die der Aufrufer festgestellt hat (Annahme). Die vier Tatsachenfelder von
  `Sekundaergruende` (Z 2, Z 4 zweimal, Z 5) sind seit Gruppe 8 Pflichtfelder ohne stille Voreinstellung `false`; `offeneGruende` und
  `keineGruende` ersetzen das frühere `{}`. Wo früher `nichtOderNichtRechtzeitigHergestellt := true` stand, steht jetzt
  `nochNichtHergestellt := true, fristAngemessenAbgelaufen := .ja` (oder `nichtImEinklangHergestellt := true`); wer die Frist
  nicht würdigt, lässt `fristAngemessenAbgelaufen` `offen`, und `behelfeOffen` nennt dann Preisminderung und Auflösung als offen.
* **Ausgewiesen:** `ohne_mangel_kein_behelf`, `zunaechst_nur_herstellung`, `geringfuegig_nur_minderung`,
  `zweifel_zu_lasten_unternehmer` und `wahl_nur_wenn_beide_moeglich` entfalten nur `behelfeFeststehend`; `rueckzahlung_frist` und
  `montage_kosten_unternehmer` sind Zahlenbeispiele. Inhalt haben `minderung_hoechstens_preis`,
  `minderung_bei_gleichem_wert_null` und `minderung_monoton` (Richtung: kleinerer Wert der Ware, größere oder gleiche
  Minderung).

## Modellannahmen

* **Beide Abhilfen unmöglich:** Sind Verbesserung und Austausch beide unmöglich und hat der Unternehmer nicht ausdrücklich
  verweigert, liefert `behelfeFeststehend` `[]` (Beispiel in `beispiele_behelfe`). Das heißt ›aus den Eingaben nicht abgeleitet‹, nicht
  „kein Behelf“: Ist keine Abhilfe möglich, liegt regelmäßig § 12 Abs 4 Z 3 vor („nach den Umständen offensichtlich …
  gar nicht“ herstellen wird), das ist im Modell die Eingabe `offensichtlichErfolglos` und wird nicht aus `moeglich`
  abgeleitet (Lesart).

* **Rundung der Preisminderung:** Das Gesetz sagt nichts zur Rundung (§ 14 Abs 2). Das Modell rechnet den geminderten Preis
  mit ganzzahliger Division auf ganze Cent ab; die Minderung ist daher der Rest und wird nie kleiner als nach genauer
  Rechnung (Lesart).
* **Fristen in Tagen:** „binnen 14 Tagen ab Zugang“ (§ 26 Abs 1): Der Tag des Zugangs zählt nicht mit, die Frist endet mit
  Ablauf des 14. Tages (§ 902 Abs 1 ABGB); ein Feiertag oder Sonntag am Ende verschiebt (§ 903 ABGB), nicht modelliert.
* **Aufwand:** Unmöglichkeit, Geringfügigkeit und die Tatsachen des Abs 4 sind Eingaben; die Unverhältnismäßigkeit des
  Aufwands, die Schwere (Z 1), die Offensichtlichkeit (Z 3) und die Angemessenheit der Frist (Z 4) sind Wertungen
  (Voreinstellung `offen`, siehe Befunde).

## Nicht modelliert

* § 13 Abs 1a und 2 (leihweise Ersatzware, überholte Ware beim Austausch) und Abs 1 (angemessene Frist) als Rechenregel,
  die Frage, ob der Verbraucher bei Verbesserung die Ware einsenden muss.
* Das Recht, die Rückzahlung bis zur Rücksendung zu verweigern, wirkt im Modell nur als Wahrheitswert (`rueckzahlungVerweigerbar`);
  wie es die 14 Tage berührt, regelt das Gesetz nicht.
* § 15 Abs 3 Satz 1 und die Frage, wer die Rücksendekosten trägt, als Betrag; § 26 Abs 2 (Zahlungsmittel).
* Nutzungsentgelt bei Auflösung (nach der Rechtsprechung eine Frage des Einzelfalls).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VGG.Behelfe

/-- Rechtsbehelfe des Verbrauchers (§ 12 Abs 1 VGG; § 20 Abs 1 VGG für digitale Leistungen). -/
inductive Behelf where
  /-- Verbesserung (Nachbesserung oder Nachtrag des Fehlenden). -/
  | verbesserung
  /-- Austausch der Ware. -/
  | austausch
  /-- Herstellung des mangelfreien Zustands bei digitalen Leistungen (§ 20 Abs 2). -/
  | herstellung
  /-- Preisminderung (§ 14). -/
  | preisminderung
  /-- Vertragsauflösung (§ 15). -/
  | aufloesung
  deriving DecidableEq, Repr

/-- Lage einer der beiden Abhilfen (Verbesserung oder Austausch). -/
structure Abhilfelage where
  /-- Die Abhilfe ist möglich. -/
  moeglich : Bool := true
  /-- § 12 Abs 2: Die Abhilfe wäre, verglichen mit der anderen, mit unverhältnismäßig hohem Aufwand verbunden
      (Wertung, Voreinstellung `offen`). -/
  unverhaeltnismaessigImVergleich : Grundlagen.Wertung.Wertung := .offen
  /-- § 12 Abs 3: Die Abhilfe wäre für den Unternehmer mit unverhältnismäßig hohem Aufwand verbunden (absolut;
      Wertung, Voreinstellung `offen`). -/
  unverhaeltnismaessigAbsolut : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Kann der Verbraucher diese Abhilfe wählen (§ 12 Abs 2 Satz 2)? Möglich und nicht im Vergleich unverhältnismäßig
    aufwendig: Kleene-Verknüpfung, die Unmöglichkeit (Tatsache) schlägt eine offene Unverhältnismäßigkeit. -/
def Abhilfelage.waehlbar (a : Abhilfelage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool a.moeglich)
    (Grundlagen.Wertung.Wertung.nicht a.unverhaeltnismaessigImVergleich)

/-- Ist diese Abhilfe für den Unternehmer unmöglich oder unverhältnismäßig aufwendig (§ 12 Abs 3)? Kleene-Verknüpfung:
    Ist sie unmöglich, steht es fest, auch wenn der Aufwand offen ist. -/
def Abhilfelage.verweigerbar (a : Abhilfelage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool (!a.moeglich)) a.unverhaeltnismaessigAbsolut

/-- Gründe für den Umstieg auf Preisminderung oder Auflösung (§ 12 Abs 4 Z 1 bis 5 VGG). Z 1 und Z 3 sind unbestimmte
    Rechtsbegriffe und seit AP 209c Gruppe 7 Wertungen (Voreinstellung `offen`, früher `Bool := false`). Z 4 ist seit AP 209c
    Gruppe 8 (Issue #855) in zwei Tatsachen und eine Wertung getrennt: „nicht im Einklang mit § 13 Abs 2 und 3 hergestellt“ und
    „noch nicht hergestellt“ sind Tatsachen, ob die verstrichene Frist „angemessen“ war, ist die Wertung
    `fristAngemessenAbgelaufen`. Z 2 und Z 5 sind Tatsachen. Die vier Tatsachenfelder sind seit Gruppe 8 **Pflichtfelder** ohne
    Voreinstellung (früher `Bool := false`: ohne Angabe lieferte das Modell still „kein Grund“); für „kein Grund“ und „noch
    nichts angegeben“ gibt es `keineGruende` und `offeneGruende`. -/
structure Sekundaergruende where
  /-- Z 1: Der Mangel ist derart schwerwiegend, dass eine sofortige Minderung oder Auflösung gerechtfertigt ist (unbestimmter
      Rechtsbegriff, Wertung, Voreinstellung `offen`; früher `Bool := false`). -/
  sofortWegenSchwere : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2: Der Unternehmer verweigert die Herstellung (berechtigt oder unberechtigt; Tatsache, Pflichtfeld). -/
  unternehmerVerweigert : Bool
  /-- Z 3: Aus Erklärungen oder Umständen ist offensichtlich, dass er nicht, nicht in angemessener Frist oder nicht
      ohne erhebliche Unannehmlichkeiten herstellen wird (Würdigung der Umstände, Wertung, Voreinstellung `offen`; früher
      `Bool := false`). -/
  offensichtlichErfolglos : Grundlagen.Wertung.Wertung := .offen
  /-- Z 4, erster Fall: Der Unternehmer hat den mangelfreien Zustand nicht im Einklang mit § 13 Abs 2 und 3 hergestellt
      (Tatsache, Pflichtfeld; Annahme: der Aufrufer hat festgestellt, dass die Herstellung den Anforderungen des § 13 Abs 2
      und 3 nicht entsprach; früher Teil von `nichtOderNichtRechtzeitigHergestellt`). -/
  nichtImEinklangHergestellt : Bool
  /-- Z 4, zweiter Fall (Tatsache): Der mangelfreie Zustand ist noch nicht hergestellt (Pflichtfeld; früher Teil von
      `nichtOderNichtRechtzeitigHergestellt`). Der zweite Fall liegt nur vor, wenn dazu die Wertung
      `fristAngemessenAbgelaufen` bejaht ist. -/
  nochNichtHergestellt : Bool
  /-- Z 4, zweiter Fall (Wertung, Voreinstellung `offen`, nicht entschieden): Seit der Verständigung vom Mangel ist eine
      angemessene Frist (§ 13 Abs 1: angemessen ab der Verständigung) abgelaufen. Das ist die Würdigung des Einzelfalls, die
      früher in `nichtOderNichtRechtzeitigHergestellt : Bool := false` steckte (Issue #855). -/
  fristAngemessenAbgelaufen : Grundlagen.Wertung.Wertung := .offen
  /-- Z 5: Ein Mangel tritt auf, obwohl der Unternehmer versucht hat, den mangelfreien Zustand herzustellen (Tatsache,
      Pflichtfeld). -/
  mangelTrotzHerstellungsversuch : Bool
  deriving DecidableEq, Repr

/-- Keine Tatsache des § 12 Abs 4 liegt vor (alle vier Tatsachenfelder `false`); Z 1, Z 3 und die Frist der Z 4 sind **offen**
    (Voreinstellung). Der Ausgangspunkt für Beispiele mit `{ offeneGruende with … }`: Wer nur eine Wertung angibt, behauptet
    damit nichts über die anderen. -/
def offeneGruende : Sekundaergruende :=
  { unternehmerVerweigert := false, nichtImEinklangHergestellt := false, nochNichtHergestellt := false,
    mangelTrotzHerstellungsversuch := false }

/-- Keiner der Gründe des § 12 Abs 4 liegt vor: Z 1 und Z 3 sind ausdrücklich verneint (`nein`), die Tatsachen Z 2, Z 4 und Z 5
    sind `false` (damit ist Z 4 auch bei offener Frist verneint: ohne Nichtherstellung keine Frist). Für Beispiele und Sätze, die
    „ohne einen Grund des Abs 4“ meinen (`offeneGruende` hat Z 1 und Z 3 `offen`). -/
def keineGruende : Sekundaergruende := { offeneGruende with sofortWegenSchwere := .nein, offensichtlichErfolglos := .nein }

/-- Z 4 als Wertung: erster Fall (Tatsache) oder zweiter Fall (noch nicht hergestellt, Tatsache, und angemessene Frist
    abgelaufen, Wertung). Kleene-Verknüpfung: Steht der erste Fall fest, steht Z 4 fest, auch wenn die Frist offen ist; ist
    noch nicht hergestellt `false`, ist der zweite Fall `nein`, auch bei offener Frist. -/
def Sekundaergruende.z4 (g : Sekundaergruende) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool g.nichtImEinklangHergestellt)
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool g.nochNichtHergestellt) g.fristAngemessenAbgelaufen)

/-- Liegt mindestens einer der Gründe des § 12 Abs 4 vor? Kleene-„oder“ der fünf Gründe (Z 1, Z 3 und die Frist der Z 4
    Wertungen, Z 2, Z 5 und der Rest der Z 4 Tatsachen): Steht ein Grund fest, steht es fest, auch wenn eine Wertung offen
    ist; sonst ist es `ja` bei einer bejahten Wertung, `nein`, wenn alle Gründe verneint sind, und sonst `offen`. -/
def Sekundaergruende.vorhanden (g : Sekundaergruende) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.oder g.sofortWegenSchwere g.offensichtlichErfolglos)
    (Grundlagen.Wertung.Wertung.oder
      (Grundlagen.Wertung.Wertung.ofBool (g.unternehmerVerweigert || g.mangelTrotzHerstellungsversuch)) g.z4)

/-- Ob der Verbraucher einen Behelf beim Warenkauf hat (§ 12 Abs 1 bis 5 VGG): ja, nein oder offen. Ohne Mangel keiner.
    Verbesserung und Austausch, wenn sie wählbar sind (Wertung, `Abhilfelage.waehlbar`); Preisminderung und Auflösung
    nur mit einem Grund des Abs 4 (Wertung, `Sekundaergruende.vorhanden`), die Auflösung nicht, wenn der Mangel erwiesen
    geringfügig ist (Abs 5; dann `nein`, auch wenn der Grund offen ist). geringfuegigErwiesen:
    Der Unternehmer hat die Geringfügigkeit bewiesen; Zweifel gehen zu seinen Lasten. Die Herstellung (§ 20 Abs 2, digital)
    gehört nicht zu den Behelfen beim Warenkauf. -/
def behelfeW (mangel : Bool) (verbesserung austausch : Abhilfelage) (g : Sekundaergruende)
    (geringfuegigErwiesen : Bool) : Behelf → Grundlagen.Wertung.Wertung
  | .verbesserung => if mangel then verbesserung.waehlbar else .nein
  | .austausch => if mangel then austausch.waehlbar else .nein
  | .herstellung => .nein
  | .preisminderung => if mangel then g.vorhanden else .nein
  | .aufloesung =>
    if mangel then Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool (!geringfuegigErwiesen)) g.vorhanden
    else .nein

/-- Die Behelfe, die beim Warenkauf **feststehen** (`behelfeW` ist `ja`), in der Reihenfolge Verbesserung, Austausch,
    Preisminderung, Auflösung. Ohne Mangel: keiner. Was von einer offenen Wertung abhängt, steht in `behelfeOffen`, nicht
    hier: Die Liste sagt nicht „kein Behelf“ über das, was offen ist. -/
def behelfeFeststehend (mangel : Bool) (verbesserung austausch : Abhilfelage) (g : Sekundaergruende)
    (geringfuegigErwiesen : Bool) : List Behelf :=
  [Behelf.verbesserung, .austausch, .preisminderung, .aufloesung].filter
    (fun b => decide (behelfeW mangel verbesserung austausch g geringfuegigErwiesen b = .ja))

/-- Die Behelfe beim Warenkauf, die **offen** sind (`behelfeW` ist `offen`): Sie hängen an einer offenen Wertung des
    Aufwands (§ 12 Abs 2 Satz 2). -/
def behelfeOffen (mangel : Bool) (verbesserung austausch : Abhilfelage) (g : Sekundaergruende)
    (geringfuegigErwiesen : Bool) : List Behelf :=
  [Behelf.verbesserung, .austausch, .preisminderung, .aufloesung].filter
    (fun b => decide (behelfeW mangel verbesserung austausch g geringfuegigErwiesen b = .offen))

/-- Hat der Unternehmer das Recht, die Herstellung zu verweigern (§ 12 Abs 3)? Nur wenn beides unmöglich oder
    unverhältnismäßig aufwendig ist (Kleene-Verknüpfung; steht eine Unmöglichkeit fest, schlägt sie einen offenen Aufwand). -/
def herstellungVerweigerbar (verbesserung austausch : Abhilfelage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und verbesserung.verweigerbar austausch.verweigerbar

/-- § 12 Abs 2a (seit 1. Oktober 2026): Muss der Unternehmer vor der Abhilfe informieren? Ja, über das Wahlrecht
    zwischen Verbesserung und Austausch und über die mögliche Fristverlängerung; die Pflicht besteht nur bei Verträgen
    ab 1. Oktober 2026 (neueFassung). -/
def informationspflicht (neueFassung : Bool) (abhilfeWirdErbracht : Bool) : Bool :=
  neueFassung && abhilfeWirdErbracht

/-- § 14 Abs 2: Der geminderte Preis in Cent: Preis mal Wert der übergebenen Ware durch Wert der mangelfreien Ware
    (ganzzahlig abgerundet). Ist die Ware mehr wert als erwartet, bleibt der Preis unverändert (Obergrenze); ist der
    mangelfreie Wert 0, wird nichts gerechnet. -/
def geminderterPreisCent (preisCent wertMangelhaftCent wertMangelfreiCent : Nat) : Nat :=
  if wertMangelfreiCent = 0 then preisCent
  else preisCent * min wertMangelhaftCent wertMangelfreiCent / wertMangelfreiCent

/-- Betrag der Preisminderung in Cent: Preis minus geminderter Preis (§ 14 Abs 2). -/
def minderungCent (preisCent wertMangelhaftCent wertMangelfreiCent : Nat) : Nat :=
  preisCent - geminderterPreisCent preisCent wertMangelhaftCent wertMangelfreiCent

/-- § 13 Abs 1, 3: Kosten der Abhilfe, die der Unternehmer trägt, in Cent: der Aufwand der Abhilfe selbst; dazu bei
    montierter Ware im Fall des Austausches immer, bei der Verbesserung nur, wenn sie die Entfernung erfordert, die
    Kosten von Aus- und Einbau. Der Verbraucher trägt nichts (Abs 1). -/
def unternehmerKostenCent (austausch : Bool) (montiertVorMangel : Bool) (verbesserungErfordertAusbau : Bool)
    (abhilfeCent ausbauCent einbauCent : Nat) : Nat :=
  abhilfeCent + (if montiertVorMangel && (austausch || verbesserungErfordertAusbau) then ausbauCent + einbauCent else 0)

/-- § 15 Abs 2: Umfang der Auflösung: bei teilweise mangelhaften Waren nur der mangelhafte Teil, es sei denn, der
    Verbraucher kann den mangelfreien Teil vernünftigerweise nicht behalten. -/
inductive Aufloesungsumfang where
  /-- Der ganze Vertrag. -/
  | gesamterVertrag
  /-- Nur der mangelhafte Teil der Waren. -/
  | nurMangelhafterTeil
  deriving DecidableEq, Repr

/-- Umfang der Auflösung nach § 15 Abs 2. -/
def aufloesungsumfang (nurTeilMangelhaft : Bool) (mangelfreierTeilZumutbar : Bool) : Aufloesungsumfang :=
  if nurTeilMangelhaft && mangelfreierTeilZumutbar then .nurMangelhafterTeil else .gesamterVertrag

/-- § 15 Abs 3 Satz 2: Der Unternehmer kann die Rückzahlung verweigern, solange er die Ware nicht zurückhat und kein
    Nachweis über die Rücksendung erbracht ist. -/
def rueckzahlungVerweigerbar (warenZurueck nachweisRuecksendung : Bool) : Bool :=
  !(warenZurueck || nachweisRuecksendung)

/-- § 26 Abs 1: Letzter Tag der Rückzahlungsfrist: 14 Tage nach dem Zugang der Erklärung (Tageszählung; der Tag des
    Zugangs zählt nicht mit, § 902 Abs 1 ABGB). -/
def rueckzahlungFristEnde (zugangTag : Nat) : Nat := zugangTag + 14

/-! ## Sätze -/

/-- Befund (§ 12 Abs 1): Ohne Mangel hat der Verbraucher keinen Behelf. -/
theorem ohne_mangel_kein_behelf (v a : Abhilfelage) (g : Sekundaergruende) (b : Bool) :
    behelfeFeststehend false v a g b = [] ∧ behelfeOffen false v a g b = [] := by
  simp [behelfeFeststehend, behelfeOffen, behelfeW]

/-- Befund (§ 12 Abs 2, 4): Ohne einen Grund des Abs 4 gibt es weder Preisminderung noch Auflösung: zunächst nur
    Herstellung. -/
theorem zunaechst_nur_herstellung (v a : Abhilfelage) (b : Bool) :
    Behelf.preisminderung ∉ behelfeFeststehend true v a keineGruende b ∧
      Behelf.aufloesung ∉ behelfeFeststehend true v a keineGruende b := by
  cases b <;>
    simp [behelfeFeststehend, behelfeW, Sekundaergruende.vorhanden, Sekundaergruende.z4, keineGruende, offeneGruende, Grundlagen.Wertung.Wertung.ofBool,
      Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 12 Abs 5): Bei erwiesen geringfügigem Mangel ist die Auflösung nie dabei, die Preisminderung bei einem
    Grund des Abs 4 aber schon. -/
theorem geringfuegig_nur_minderung (v a : Abhilfelage) (g : Sekundaergruende) (hg : g.vorhanden = .ja) :
    Behelf.aufloesung ∉ behelfeFeststehend true v a g true ∧ Behelf.preisminderung ∈ behelfeFeststehend true v a g true := by
  simp [behelfeFeststehend, behelfeW, hg, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 12 Abs 5 Satz 2): Bei Zweifeln (nicht erwiesen geringfügig) ist die Auflösung bei einem Grund des Abs 4
    möglich. -/
theorem zweifel_zu_lasten_unternehmer (v a : Abhilfelage) (g : Sekundaergruende) (hg : g.vorhanden = .ja) :
    Behelf.aufloesung ∈ behelfeFeststehend true v a g false := by
  simp [behelfeFeststehend, behelfeW, hg, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 12 Abs 2): Der Verbraucher kann nur dann zwischen Verbesserung und Austausch wählen, wenn beide
    wählbar sind; ist eine unmöglich, bleibt nur die andere. -/
theorem wahl_nur_wenn_beide_moeglich (v a : Abhilfelage) (g : Sekundaergruende) (b : Bool) :
    (Behelf.verbesserung ∈ behelfeFeststehend true v a g b ∧ Behelf.austausch ∈ behelfeFeststehend true v a g b) ↔
      (v.waehlbar = .ja ∧ a.waehlbar = .ja) := by
  simp [behelfeFeststehend, behelfeW]

/-- Befund (§ 14 Abs 2): Die Minderung übersteigt nie den Preis. -/
theorem minderung_hoechstens_preis (p w f : Nat) : minderungCent p w f ≤ p := by
  simp [minderungCent]

/-- Befund (§ 14 Abs 2): Hat die übergebene Ware den vollen Wert der mangelfreien Ware, gibt es keine Minderung. -/
theorem minderung_bei_gleichem_wert_null (p w : Nat) (hw : 0 < w) : minderungCent p w w = 0 := by
  have h : p * w / w = p := Nat.mul_div_cancel p hw
  simp [minderungCent, geminderterPreisCent, Nat.ne_of_gt hw, h]

/-- Befund (§ 14 Abs 2): Je weniger die mangelhafte Ware wert ist, desto höher die Minderung (nie niedriger). -/
theorem minderung_monoton (p w1 w2 f : Nat) (h : w1 ≤ w2) :
    minderungCent p w2 f ≤ minderungCent p w1 f := by
  unfold minderungCent geminderterPreisCent
  by_cases hf : f = 0
  · simp [hf]
  · simp only [hf, ↓reduceIte]
    have h0 : min w1 f ≤ min w2 f := by omega
    have h1 : p * min w1 f / f ≤ p * min w2 f / f :=
      Nat.div_le_div_right (Nat.mul_le_mul_left p h0)
    have h2 : p * min w2 f / f ≤ p := by
      calc p * min w2 f / f ≤ p * f / f := Nat.div_le_div_right (Nat.mul_le_mul_left p (Nat.min_le_right _ _))
        _ = p := Nat.mul_div_cancel p (Nat.pos_of_ne_zero hf)
    omega

/-- Befund (§ 13 Abs 1): Beim Austausch eines montierten Geräts trägt der Unternehmer auch Aus- und Einbau; bei
    Verbesserung ohne Ausbau nicht. Beispiel: Reparatur 90 Euro, Ausbau 80, Einbau 120. -/
theorem montage_kosten_unternehmer :
    unternehmerKostenCent true true false 9000 8000 12000 = 29000 ∧
    unternehmerKostenCent false true false 9000 8000 12000 = 9000 ∧
    unternehmerKostenCent false true true 9000 8000 12000 = 29000 ∧
    unternehmerKostenCent true false false 9000 8000 12000 = 9000 := by
  decide

/-- Befund (§ 26 Abs 1): Rückzahlung spätestens am 14. Tag nach dem Zugang: Zugang am Tag 100 gibt Ende Tag 114. -/
theorem rueckzahlung_frist : rueckzahlungFristEnde 100 = 114 ∧ rueckzahlungFristEnde 0 = 14 := by
  decide

/-- **Satz (Verhaltenserhalt, AP 209c):** Sind beide Wertungen der beiden Lagen entschieden (`ja` oder `nein`), liefert
    `waehlbar` genau das, was die frühere Wahrheitswert-Fassung lieferte: `moeglich && !unverhaeltnismaessigImVergleich`. -/
theorem waehlbar_wie_bisher (a : Abhilfelage) (b : Bool)
    (h : a.unverhaeltnismaessigImVergleich = Grundlagen.Wertung.Wertung.ofBool b) :
    a.waehlbar = Grundlagen.Wertung.Wertung.ofBool (a.moeglich && !b) := by
  unfold Abhilfelage.waehlbar
  rw [h]
  cases a.moeglich <;> cases b <;> simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und,
    Grundlagen.Wertung.Wertung.nicht]

/-- **Satz (Verhaltenserhalt, AP 209c):** wie `waehlbar_wie_bisher` für `verweigerbar`
    (`!moeglich || unverhaeltnismaessigAbsolut`). -/
theorem verweigerbar_wie_bisher (a : Abhilfelage) (b : Bool)
    (h : a.unverhaeltnismaessigAbsolut = Grundlagen.Wertung.Wertung.ofBool b) :
    a.verweigerbar = Grundlagen.Wertung.Wertung.ofBool (!a.moeglich || b) := by
  unfold Abhilfelage.verweigerbar
  rw [h]
  cases a.moeglich <;> cases b <;> simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder]

/-- **Satz (feststehend schlägt offen):** Eine unmögliche Abhilfe ist nicht wählbar und für den Unternehmer verweigerbar,
    gleichgültig, wie die Aufwandsfragen ausgehen (auch wenn sie offen sind). -/
theorem unmoeglich_schlaegt_offen (a : Abhilfelage) (h : a.moeglich = false) :
    a.waehlbar = .nein ∧ a.verweigerbar = .ja := by
  unfold Abhilfelage.waehlbar Abhilfelage.verweigerbar
  rw [h]
  cases a.unverhaeltnismaessigImVergleich <;> cases a.unverhaeltnismaessigAbsolut <;>
    simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
      Grundlagen.Wertung.Wertung.nicht]

/-- Die Lage einer Abhilfe als Eingabe: `a'` verfeinert `a`, wenn `moeglich` gleich bleibt und die beiden Wertungen
    verfeinert werden; entschieden heißt: keine der beiden ist offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Abhilfelage :=
  ⟨fun a a' => a'.moeglich = a.moeglich ∧
      Grundlagen.Wertung.Wertung.Verfeinert a.unverhaeltnismaessigImVergleich a'.unverhaeltnismaessigImVergleich ∧
      Grundlagen.Wertung.Wertung.Verfeinert a.unverhaeltnismaessigAbsolut a'.unverhaeltnismaessigAbsolut,
   fun a => a.unverhaeltnismaessigImVergleich ≠ .offen ∧ a.unverhaeltnismaessigAbsolut ≠ .offen⟩

/-- **Satz (Monotonie, `waehlbar`):** Wer den Aufwand entscheidet, verfeinert die Wählbarkeit. -/
theorem waehlbar_monoton : Grundlagen.WertungSchnittstelle.Monoton Abhilfelage.waehlbar := by
  rintro a a' ⟨hm, h1, _⟩
  show Grundlagen.Wertung.Wertung.Verfeinert a.waehlbar a'.waehlbar
  unfold Abhilfelage.waehlbar
  rw [hm]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.nicht_mono h1)

/-- **Satz (Monotonie, `verweigerbar`).** -/
theorem verweigerbar_monoton : Grundlagen.WertungSchnittstelle.Monoton Abhilfelage.verweigerbar := by
  rintro a a' ⟨hm, _, h2⟩
  show Grundlagen.Wertung.Wertung.Verfeinert a.verweigerbar a'.verweigerbar
  unfold Abhilfelage.verweigerbar
  rw [hm]
  exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) h2

/-- **Satz (Exaktheit, `waehlbar`):** Ist die Wählbarkeit offen, ist die Abhilfe möglich und der Aufwand im Vergleich
    offen; mit `nein` wird sie `ja`, mit `ja` wird sie `nein`. Die Wertung kommt genau einmal vor (read-once). -/
theorem waehlbar_exakt : Grundlagen.WertungSchnittstelle.Exakt Abhilfelage.waehlbar := by
  intro a ho
  have ho' : a.waehlbar = .offen := Decidable.of_not_not ho
  have hm : a.moeglich = true := by
    cases hm : a.moeglich
    · have := (unmoeglich_schlaegt_offen a hm).1
      rw [this] at ho'; exact absurd ho' (by decide)
    · rfl
  have hw : a.unverhaeltnismaessigImVergleich = .offen := by
    unfold Abhilfelage.waehlbar at ho'
    rw [hm] at ho'
    cases hw : a.unverhaeltnismaessigImVergleich <;>
      simp [hw, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und,
        Grundlagen.Wertung.Wertung.nicht] at ho'
    rfl
  refine ⟨{ a with unverhaeltnismaessigImVergleich := .nein }, { a with unverhaeltnismaessigImVergleich := .ja },
    ⟨rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩,
    ⟨rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩, ?_, ?_, ?_⟩
  · show Abhilfelage.waehlbar { a with unverhaeltnismaessigImVergleich := .nein } ≠ .offen
    simp [Abhilfelage.waehlbar, hm, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und,
      Grundlagen.Wertung.Wertung.nicht]
  · show Abhilfelage.waehlbar { a with unverhaeltnismaessigImVergleich := .ja } ≠ .offen
    simp [Abhilfelage.waehlbar, hm, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und,
      Grundlagen.Wertung.Wertung.nicht]
  · show ¬ Grundlagen.Wertung.Wertung.Verfeinert (Abhilfelage.waehlbar { a with unverhaeltnismaessigImVergleich := .nein })
      (Abhilfelage.waehlbar { a with unverhaeltnismaessigImVergleich := .ja })
    simp [Abhilfelage.waehlbar, hm, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und,
      Grundlagen.Wertung.Wertung.nicht, Grundlagen.Wertung.Wertung.Verfeinert]

/-- **Satz (Monotonie und Exaktheit, `waehlbar`, Schnittstelle):** `waehlbar_monoton` und `waehlbar_exakt`; damit ist die
    Wählbarkeit offen genau dann, wenn zwei Verfeinerungen des Aufwands verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem waehlbar_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Abhilfelage.waehlbar ∧
      Grundlagen.WertungSchnittstelle.Exakt Abhilfelage.waehlbar :=
  ⟨waehlbar_monoton, waehlbar_exakt⟩

/-- Die Lage einer Abhilfe verfeinert sich selbst. -/
theorem abhilfelage_verfeinert_refl (a : Abhilfelage) : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a a :=
  ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Exaktheit, `verweigerbar`, AP 209c Gruppe 7, Issue #807):** Ist die Verweigerbarkeit offen, ist die Abhilfe möglich
    und der absolute Aufwand offen; mit `ja` wird sie `ja`, mit `nein` wird sie `nein`. Die Wertung kommt in
    `oder (ofBool !moeglich) absolut` genau einmal vor (read-once), das ist das Gegenstück zu `waehlbar_exakt`
    (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). -/
theorem verweigerbar_exakt : Exakt Abhilfelage.verweigerbar := by
  refine Exakt.entscheide
    (fun pos a => { a with
      unverhaeltnismaessigAbsolut := entscheideWertung a.unverhaeltnismaessigAbsolut (Grundlagen.Wertung.Wertung.ofBool pos) })
    ?_ ?_
  · intro pos a
    exact ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, entscheideWertung_verfeinert _ _⟩
  · intro pos a
    unfold Abhilfelage.verweigerbar
    dsimp only
    rw [entscheideWertung_oder, entscheideWertung_ofBool]

/-- **Satz (Monotonie und Exaktheit, `verweigerbar`, Schnittstelle):** `verweigerbar_monoton` und `verweigerbar_exakt`; damit ist
    die Verweigerbarkeit offen genau dann, wenn zwei Verfeinerungen des Aufwands verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem verweigerbar_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Abhilfelage.verweigerbar ∧
      Grundlagen.WertungSchnittstelle.Exakt Abhilfelage.verweigerbar :=
  ⟨verweigerbar_monoton, verweigerbar_exakt⟩

/-- **Satz (Vollständigkeit, `waehlbar` und `verweigerbar`):** Sind beide Wertungen der Lage entschieden, sind Wählbarkeit und
    Verweigerbarkeit entschieden. -/
theorem waehlbar_verweigerbar_vollstaendig :
    Grundlagen.WertungSchnittstelle.Vollstaendig Abhilfelage.waehlbar ∧
      Grundlagen.WertungSchnittstelle.Vollstaendig Abhilfelage.verweigerbar := by
  constructor
  · rintro a ⟨h1, _⟩
    show a.waehlbar ≠ .offen
    unfold Abhilfelage.waehlbar
    revert h1
    cases a.moeglich <;> cases a.unverhaeltnismaessigImVergleich <;>
      simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht]
  · rintro a ⟨_, h2⟩
    show a.verweigerbar ≠ .offen
    unfold Abhilfelage.verweigerbar
    revert h2
    cases a.moeglich <;> cases a.unverhaeltnismaessigAbsolut <;>
      simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder]

/-- **Satz (Monotonie, `herstellungVerweigerbar`):** Entscheidet man den Aufwand der beiden Abhilfen, verfeinert sich die
    Verweigerbarkeit der Herstellung. -/
theorem herstellungVerweigerbar_monoton :
    Grundlagen.WertungSchnittstelle.Monoton (fun p : Abhilfelage × Abhilfelage => herstellungVerweigerbar p.1 p.2) := by
  rintro ⟨v, a⟩ ⟨v', a'⟩ ⟨h1, h2⟩
  exact Grundlagen.Wertung.Wertung.und_mono (verweigerbar_monoton _ _ h1) (verweigerbar_monoton _ _ h2)

/-- **Satz (Exaktheit, `herstellungVerweigerbar`, AP 209c Gruppe 7):** Das Recht, die Herstellung zu verweigern, ist offen genau
    dann, wenn zwei Verfeinerungen des Aufwands (beider Abhilfen) verschieden ausgehen. Die beiden `verweigerbar` stehen auf
    verschiedenen Lagen (einem Paar): `Grundlagen.WertungSchnittstelle.Exakt.prod_und`. -/
theorem herstellungVerweigerbar_exakt :
    Grundlagen.WertungSchnittstelle.Exakt (fun p : Abhilfelage × Abhilfelage => herstellungVerweigerbar p.1 p.2) :=
  Grundlagen.WertungSchnittstelle.Exakt.prod_und abhilfelage_verfeinert_refl abhilfelage_verfeinert_refl
    verweigerbar_exakt verweigerbar_exakt

/-- Die Gründe des § 12 Abs 4 als Eingabe: `g'` verfeinert `g`, wenn die vier Tatsachen gleich bleiben und die drei Wertungen
    (Z 1, Z 3 und die Frist der Z 4) verfeinert werden; entschieden heißt: keine der drei ist offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Sekundaergruende :=
  ⟨fun g g' => g'.unternehmerVerweigert = g.unternehmerVerweigert ∧
      g'.nichtImEinklangHergestellt = g.nichtImEinklangHergestellt ∧
      g'.nochNichtHergestellt = g.nochNichtHergestellt ∧
      g'.mangelTrotzHerstellungsversuch = g.mangelTrotzHerstellungsversuch ∧
      Grundlagen.Wertung.Wertung.Verfeinert g.sofortWegenSchwere g'.sofortWegenSchwere ∧
      Grundlagen.Wertung.Wertung.Verfeinert g.offensichtlichErfolglos g'.offensichtlichErfolglos ∧
      Grundlagen.Wertung.Wertung.Verfeinert g.fristAngemessenAbgelaufen g'.fristAngemessenAbgelaufen,
   fun g => g.sofortWegenSchwere ≠ .offen ∧ g.offensichtlichErfolglos ≠ .offen ∧ g.fristAngemessenAbgelaufen ≠ .offen⟩

/-- Die Gründe verfeinern sich selbst. -/
theorem sekundaergruende_verfeinert_refl (g : Sekundaergruende) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert g g :=
  ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _⟩

/-- **Satz (Verhaltenserhalt, AP 209c Gruppe 7 und 8):** Sind Z 1, Z 3 und die Frist der Z 4 entschieden (`ofBool b1`, `ofBool b2`,
    `ofBool b3`), liefert `vorhanden` genau das, was die frühere Wahrheitswert-Fassung lieferte: das „oder“ der fünf Gründe
    (mit Z 4 als „nicht im Einklang oder (noch nicht hergestellt und Frist abgelaufen)“; bisher das eine Feld
    `nichtOderNichtRechtzeitigHergestellt`). -/
theorem vorhanden_wie_bisher (g : Sekundaergruende) (b1 b2 b3 : Bool)
    (h1 : g.sofortWegenSchwere = Grundlagen.Wertung.Wertung.ofBool b1)
    (h3 : g.offensichtlichErfolglos = Grundlagen.Wertung.Wertung.ofBool b2)
    (h4 : g.fristAngemessenAbgelaufen = Grundlagen.Wertung.Wertung.ofBool b3) :
    g.vorhanden = Grundlagen.Wertung.Wertung.ofBool
      (b1 || g.unternehmerVerweigert || b2 ||
        (g.nichtImEinklangHergestellt || (g.nochNichtHergestellt && b3)) || g.mangelTrotzHerstellungsversuch) := by
  unfold Sekundaergruende.vorhanden Sekundaergruende.z4
  rw [h1, h3, h4]
  cases b1 <;> cases b2 <;> cases b3 <;> cases g.unternehmerVerweigert <;> cases g.nichtImEinklangHergestellt <;>
    cases g.nochNichtHergestellt <;> cases g.mangelTrotzHerstellungsversuch <;>
    simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]

/-- **Satz (feststehend schlägt offen):** Steht ein Grund fest (Verweigerung, Mangel trotz Versuch oder Herstellung nicht im
    Einklang mit § 13 Abs 2 und 3), steht `vorhanden` auf `ja`, auch wenn Z 1, Z 3 und die Frist offen sind. Der zweite Fall der
    Z 4 (noch nicht hergestellt und angemessene Frist abgelaufen) hängt an der Wertung der Frist und steht in `z4_getrennt`. -/
theorem vorhanden_feststehend (g : Sekundaergruende)
    (h : (g.unternehmerVerweigert || g.nichtImEinklangHergestellt || g.mangelTrotzHerstellungsversuch) = true) :
    g.vorhanden = .ja := by
  unfold Sekundaergruende.vorhanden Sekundaergruende.z4
  revert h
  cases g.unternehmerVerweigert <;> cases g.nichtImEinklangHergestellt <;> cases g.mangelTrotzHerstellungsversuch <;>
    cases g.sofortWegenSchwere <;> cases g.offensichtlichErfolglos <;> cases g.fristAngemessenAbgelaufen <;>
    cases g.nochNichtHergestellt <;>
    simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Z 4 getrennt, Issue #855):** Ist noch nicht hergestellt (Tatsache) und ist die angemessene Frist abgelaufen (Wertung
    `ja`), liegt Z 4 vor; ist noch nicht hergestellt `false` und ist die Herstellung im Einklang, liegt Z 4 nicht vor, auch
    wenn die Frist offen ist; ist noch nicht hergestellt und die Frist offen, ist Z 4 offen. -/
theorem z4_getrennt (g : Sekundaergruende) (hn : g.nichtImEinklangHergestellt = false) :
    (g.nochNichtHergestellt = true → g.fristAngemessenAbgelaufen = .ja → g.z4 = .ja) ∧
    (g.nochNichtHergestellt = false → g.z4 = .nein) ∧
    (g.nochNichtHergestellt = true → g.fristAngemessenAbgelaufen = .offen → g.z4 = .offen) ∧
    (g.nochNichtHergestellt = true → g.fristAngemessenAbgelaufen = .nein → g.z4 = .nein) := by
  unfold Sekundaergruende.z4
  rw [hn]
  refine ⟨fun h1 h2 => ?_, fun h1 => ?_, fun h1 h2 => ?_, fun h1 h2 => ?_⟩
  · simp [h1, h2, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]
  · simp [h1, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]
  · simp [h1, h2, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]
  · simp [h1, h2, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie, `vorhanden`):** Entscheidet man Z 1, Z 3 oder die Frist der Z 4, verfeinert sich `vorhanden`. -/
theorem vorhanden_monoton : Grundlagen.WertungSchnittstelle.Monoton Sekundaergruende.vorhanden := by
  rintro g g' ⟨h2, h4, h5, h6, h1, h3, hf⟩
  show Grundlagen.Wertung.Wertung.Verfeinert g.vorhanden g'.vorhanden
  unfold Sekundaergruende.vorhanden Sekundaergruende.z4
  rw [h2, h4, h5, h6]
  exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.oder_mono h1 h3)
    (Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
      (Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
        (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hf)))

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Exaktheit, `vorhanden`, AP 209c Gruppe 7 und 8):** Ist `vorhanden` offen, steht kein Grund fest, und Z 1, Z 3 und die
    Frist der Z 4 werden einmal auf `ja` und einmal auf `nein` entschieden. Die drei Wertungen kommen genau einmal vor
    (read-once). -/
theorem vorhanden_exakt : Exakt Sekundaergruende.vorhanden := by
  refine Exakt.entscheide
    (fun pos g => { g with
      sofortWegenSchwere := entscheideWertung g.sofortWegenSchwere (Grundlagen.Wertung.Wertung.ofBool pos)
      offensichtlichErfolglos := entscheideWertung g.offensichtlichErfolglos (Grundlagen.Wertung.Wertung.ofBool pos)
      fristAngemessenAbgelaufen :=
        entscheideWertung g.fristAngemessenAbgelaufen (Grundlagen.Wertung.Wertung.ofBool pos) })
    ?_ ?_
  · intro pos g
    exact ⟨rfl, rfl, rfl, rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _⟩
  · intro pos g
    unfold Sekundaergruende.vorhanden Sekundaergruende.z4
    dsimp only
    simp only [entscheideWertung_oder, entscheideWertung_und, entscheideWertung_ofBool]

/-- **Satz (Monotonie und Exaktheit, `vorhanden`, Schnittstelle):** Der Umstieg auf Preisminderung oder Auflösung ist offen
    genau dann, wenn zwei Verfeinerungen von Z 1, Z 3 und der Frist der Z 4 verschieden ausgehen. -/
theorem vorhanden_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Sekundaergruende.vorhanden ∧
      Grundlagen.WertungSchnittstelle.Exakt Sekundaergruende.vorhanden :=
  ⟨vorhanden_monoton, vorhanden_exakt⟩

/-- **Satz (Vollständigkeit, `vorhanden`):** Sind Z 1, Z 3 und die Frist der Z 4 entschieden, ist `vorhanden` entschieden. -/
theorem vorhanden_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig Sekundaergruende.vorhanden := by
  rintro g ⟨h1, h3, h4⟩
  show g.vorhanden ≠ .offen
  unfold Sekundaergruende.vorhanden Sekundaergruende.z4
  revert h1 h3 h4
  cases g.sofortWegenSchwere <;> cases g.offensichtlichErfolglos <;> cases g.fristAngemessenAbgelaufen <;>
    cases g.unternehmerVerweigert <;> cases g.nichtImEinklangHergestellt <;> cases g.nochNichtHergestellt <;>
    cases g.mangelTrotzHerstellungsversuch <;>
    simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie, `behelfeW`, Schnittstelle):** Entscheidet man den Aufwand beider Abhilfen, verfeinert sich für jeden
    Behelf die Wertung, ob er besteht (`Monoton.bestimmt_bleibt`: Was feststeht, bleibt). -/
theorem behelfeW_monoton (mangel : Bool) (g : Sekundaergruende) (gf : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton
      (fun p : Abhilfelage × Abhilfelage => behelfeW mangel p.1 p.2 g gf) := by
  rintro p p' ⟨h1, h2⟩ b
  show Grundlagen.Wertung.Wertung.Verfeinert (behelfeW mangel p.1 p.2 g gf b) (behelfeW mangel p'.1 p'.2 g gf b)
  cases b <;> simp only [behelfeW] <;>
    first
    | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    | (cases mangel <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
        first
        | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
        | exact waehlbar_monoton _ _ h1
        | exact waehlbar_monoton _ _ h2)

/-- **Satz (Monotonie, `behelfeW`, mit den Gründen, AP 209c Gruppe 7):** Entscheidet man den Aufwand beider Abhilfen und die
    Wertungen Z 1 und Z 3 des § 12 Abs 4, verfeinert sich für jeden Behelf die Wertung, ob er besteht. -/
theorem behelfeW_gruende_monoton (mangel : Bool) (gf : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton
      (fun p : Abhilfelage × Abhilfelage × Sekundaergruende => behelfeW mangel p.1 p.2.1 p.2.2 gf) := by
  rintro ⟨v, a, g⟩ ⟨v', a', g'⟩ ⟨h1, h2, h3⟩ b
  show Grundlagen.Wertung.Wertung.Verfeinert (behelfeW mangel v a g gf b) (behelfeW mangel v' a' g' gf b)
  cases b <;> cases mangel <;> simp only [behelfeW, Bool.false_eq_true, ↓reduceIte] <;>
    first
    | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    | exact waehlbar_monoton _ _ h1
    | exact waehlbar_monoton _ _ h2
    | exact vorhanden_monoton _ _ h3
    | exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) (vorhanden_monoton _ _ h3)

/-- Hilfssatz: Eine Funktion, die stets einen entschiedenen Wert liefert, ist exakt (ein offenes Ergebnis kommt nie vor). -/
theorem exakt_konstant_entschieden {α : Type} [Grundlagen.WertungSchnittstelle.Verfeinerbar α]
    (w : Grundlagen.Wertung.Wertung) (h : w ≠ .offen) :
    Grundlagen.WertungSchnittstelle.Exakt (fun _ : α => w) :=
  fun _ ho => absurd h ho

/-- **Satz (Exaktheit, Preisminderung und Auflösung, AP 209c Gruppe 7):** Bei einem Mangel ist die Preisminderung offen genau
    dann, wenn zwei Verfeinerungen der Wertungen Z 1 und Z 3 verschieden ausgehen (`vorhanden_exakt`); bei der Auflösung
    zusätzlich nur, wenn die Geringfügigkeit nicht erwiesen ist (sonst steht `nein` fest). Ohne Mangel ist beides `nein`. -/
theorem behelfeW_gruende_exakt (mangel gf : Bool) (v a : Abhilfelage) :
    Grundlagen.WertungSchnittstelle.Exakt (fun g : Sekundaergruende => behelfeW mangel v a g gf .preisminderung) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun g : Sekundaergruende => behelfeW mangel v a g gf .aufloesung) := by
  cases mangel
  · exact ⟨exakt_konstant_entschieden _ (by decide), exakt_konstant_entschieden _ (by decide)⟩
  · exact ⟨vorhanden_exakt, Grundlagen.WertungSchnittstelle.Exakt.ofBool_und (!gf) vorhanden_exakt⟩

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beide Abhilfen möglich, der Aufwand ausdrücklich nicht unverhältnismäßig (Annahme dieser Beispiele). -/
def beideMoeglich : Abhilfelage := { unverhaeltnismaessigImVergleich := .nein, unverhaeltnismaessigAbsolut := .nein }

/-- Eine unmögliche Abhilfe (der Aufwand ist dann gleichgültig). -/
def unmoeglich : Abhilfelage :=
  { moeglich := false, unverhaeltnismaessigImVergleich := .nein, unverhaeltnismaessigAbsolut := .nein }

/-- Eine mögliche Abhilfe, deren Aufwand offen ist (Voreinstellung: weder als verhältnismäßig noch als
    unverhältnismäßig angenommen). -/
def offenerAufwand : Abhilfelage := {}

/-- Jeder Ausgang von `behelfeFeststehend` kommt vor: mangelfrei, nur Herstellung nach Wahl, nur Austausch, Herstellung nach Wahl
    mit Minderung und Auflösung, Minderung ohne Auflösung (geringfügig). Das Beispiel mit zwei unmöglichen Abhilfen
    und ohne Grund des Abs 4 (`[]`) zeigt nur, dass das Modell Z 3 nicht aus der Unmöglichkeit ableitet (siehe
    Modellannahmen), nicht dass der Verbraucher dann rechtlos wäre. -/
theorem beispiele_behelfe :
    behelfeFeststehend false beideMoeglich beideMoeglich keineGruende false = [] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich keineGruende false = [.verbesserung, .austausch] ∧
    behelfeFeststehend true unmoeglich beideMoeglich keineGruende false = [.austausch] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with unternehmerVerweigert := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true unmoeglich unmoeglich { offeneGruende with unternehmerVerweigert := true } true = [.preisminderung] ∧
    behelfeFeststehend true unmoeglich unmoeglich keineGruende false = [] ∧
    herstellungVerweigerbar unmoeglich { unverhaeltnismaessigAbsolut := .ja } = .ja ∧
    herstellungVerweigerbar unmoeglich beideMoeglich = .nein := by
  decide

/-- **Beispiel (offener Aufwand, AP 209c):** Ist der Aufwand der Verbesserung im Vergleich offen, steht der Behelf
    „Verbesserung“ nicht fest und ist nicht ausgeschlossen: Er ist offen (`behelfeOffen`), der Austausch bleibt
    feststehend. Ist die Verbesserung unmöglich, schlägt das den offenen Aufwand: Sie ist nicht wählbar, nichts ist offen.
    Die Verweigerung der Herstellung ist offen, wenn eine Abhilfe unmöglich und die andere im Aufwand offen ist. Die
    Herstellung (§ 20 Abs 2, digital) gehört nicht zu den Behelfen beim Warenkauf (`nein`). -/
theorem behelfe_offen_beispiel :
    behelfeFeststehend true offenerAufwand beideMoeglich keineGruende false = [.austausch] ∧
    behelfeOffen true offenerAufwand beideMoeglich keineGruende false = [.verbesserung] ∧
    behelfeFeststehend true unmoeglich offenerAufwand keineGruende false = [] ∧
    behelfeOffen true unmoeglich offenerAufwand keineGruende false = [.austausch] ∧
    behelfeOffen true unmoeglich unmoeglich keineGruende false = [] ∧
    behelfeW true offenerAufwand offenerAufwand keineGruende false .verbesserung = .offen ∧
    herstellungVerweigerbar unmoeglich offenerAufwand = .offen ∧
    herstellungVerweigerbar unmoeglich { moeglich := false, unverhaeltnismaessigAbsolut := .ja } = .ja ∧
    behelfeW true offenerAufwand offenerAufwand keineGruende false .herstellung = .nein := by
  decide

/-- **Beispiel (offene Gründe des Abs 4, AP 209c Gruppe 7):** Sind „derart schwerwiegend“ (Z 1) und „offensichtlich erfolglos“
    (Z 3) offen (`offeneGruende`) und liegt keine Tatsache vor, sind Preisminderung und Auflösung offen (nicht
    ausgeschlossen): `behelfeOffen`. Ein feststehender Grund (hier die Verweigerung) schlägt das Offene; ein bejahter Grund
    ebenso; sind beide Wertungen verneint, steht „kein Grund“ fest. Bei erwiesener Geringfügigkeit ist die Auflösung `nein`,
    auch wenn der Grund offen ist, die Preisminderung bleibt offen. Der Verbraucher hat auch dann Verbesserung und Austausch
    (ausdrücklich nicht unverhältnismäßig: `beideMoeglich`). -/
theorem behelfe_gruende_offen_beispiel :
    behelfeFeststehend true beideMoeglich beideMoeglich offeneGruende false = [.verbesserung, .austausch] ∧
    behelfeOffen true beideMoeglich beideMoeglich offeneGruende false = [.preisminderung, .aufloesung] ∧
    behelfeOffen true beideMoeglich beideMoeglich offeneGruende true = [.preisminderung] ∧
    behelfeW true beideMoeglich beideMoeglich offeneGruende true .aufloesung = .nein ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with unternehmerVerweigert := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with sofortWegenSchwere := .ja } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with offensichtlichErfolglos := .ja } true =
      [.verbesserung, .austausch, .preisminderung] ∧
    behelfeOffen true beideMoeglich beideMoeglich { offeneGruende with sofortWegenSchwere := .nein } false = [.preisminderung, .aufloesung] ∧
    behelfeOffen true beideMoeglich beideMoeglich { offeneGruende with offensichtlichErfolglos := .nein } false = [.preisminderung, .aufloesung] ∧
    behelfeOffen true beideMoeglich beideMoeglich keineGruende false = [] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich keineGruende false = [.verbesserung, .austausch] ∧
    behelfeW false beideMoeglich beideMoeglich offeneGruende false .preisminderung = .nein := by
  decide

/-- **Beispiel (Z 4 getrennt, AP 209c Gruppe 8, Issue #855):** „Noch nicht hergestellt“ ist die Tatsache, ob die Frist
    „angemessen“ war, die Wertung. Ist die Herstellung nicht im Einklang mit § 13 Abs 2 und 3 erfolgt, steht Z 4 fest, auch
    wenn die Frist offen ist: Preisminderung und Auflösung stehen fest. Ist noch nicht hergestellt und die Frist offen, sind
    beide offen (`behelfeOffen`); ist die Frist angemessen abgelaufen (`ja`), stehen sie fest; war sie nicht angemessen
    abgelaufen (`nein`), steht „kein Grund“ fest. Ist schon hergestellt, hilft auch eine bejahte Frist nicht (kein Grund,
    ohne die Wertung zu entscheiden: die Tatsache schlägt das Offene). -/
theorem behelfe_z4_getrennt_beispiel :
    behelfeFeststehend true beideMoeglich beideMoeglich { keineGruende with nichtImEinklangHergestellt := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with nichtImEinklangHergestellt := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeOffen true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := true } false = [.preisminderung, .aufloesung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := true, fristAngemessenAbgelaufen := .ja } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := true, fristAngemessenAbgelaufen := .nein } false =
      [.verbesserung, .austausch] ∧
    behelfeOffen true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := true, fristAngemessenAbgelaufen := .nein } false = [] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := false, fristAngemessenAbgelaufen := .ja } false =
      [.verbesserung, .austausch] ∧
    behelfeOffen true beideMoeglich beideMoeglich
      { keineGruende with nochNichtHergestellt := false } false = [] ∧
    behelfeOffen true beideMoeglich beideMoeglich
      { offeneGruende with nochNichtHergestellt := true } true = [.preisminderung] := by
  decide

/-- Preisminderung: Kaufpreis 799 Euro, Wert der übergebenen Ware 680 Euro, Wert der mangelfreien Ware 850 Euro:
    Der geminderte Preis ist 799 mal 680 durch 850 gleich 639,20 Euro, die Minderung 159,80 Euro. Ein nicht
    aufgehender Fall: Preis 100 Euro, Werte 1 und 3 Euro: geminderter Preis 3333 Cent (statt 3333,33…), Minderung
    6667 Cent. -/
theorem beispiele_minderung :
    geminderterPreisCent 79900 68000 85000 = 63920 ∧ minderungCent 79900 68000 85000 = 15980 ∧
    geminderterPreisCent 10000 100 300 = 3333 ∧ minderungCent 10000 100 300 = 6667 ∧
    minderungCent 79900 85000 85000 = 0 ∧ minderungCent 79900 90000 85000 = 0 ∧
    minderungCent 79900 0 85000 = 79900 := by
  decide

/-- Aufloesungsumfang, Verweigerung und Information (alle Ausgänge). -/
theorem beispiele_sonstiges :
    aufloesungsumfang true true = .nurMangelhafterTeil ∧
    aufloesungsumfang true false = .gesamterVertrag ∧
    aufloesungsumfang false true = .gesamterVertrag ∧
    rueckzahlungVerweigerbar false false = true ∧ rueckzahlungVerweigerbar true false = false ∧
    rueckzahlungVerweigerbar false true = false ∧
    informationspflicht true true = true ∧ informationspflicht false true = false := by
  decide

end AustrianLawLean.VGG.Behelfe
