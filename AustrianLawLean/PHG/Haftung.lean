import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.FAGG.Verbraucherkauf

/-!
# Produkthaftung (§§ 1 bis 9, 11 bis 15 PHG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Produkthaftungsgesetz, BGBl. Nr.
99/1988 (Gesetzesnummer `10002864`): § 1 (`NOR12036589`), § 2 (`NOR40022050`), § 3 (`NOR12034520`),
§ 4 (`NOR12041225`), § 5 (`NOR12034522`), § 6 (`NOR12034523`), § 7 (`NOR12034524`), § 8
(`NOR12041226`), § 9 (`NOR12036591`), § 11 (`NOR12034528`), § 12 (`NOR12034529`), § 13
(`NOR12036592`), § 14 (`NOR12034531`), § 15 (`NOR12036593`).

Zitate:
* **§ 1 Abs 1 PHG:** „Wird durch den Fehler eines Produkts ein Mensch getötet, am Körper verletzt oder
  an der Gesundheit geschädigt oder eine von dem Produkt verschiedene körperliche Sache beschädigt, so
  haftet für den Ersatz des Schadens 1. der Unternehmer, der es hergestellt und in den Verkehr
  gebracht hat, 2. der Unternehmer, der es zum Vertrieb in den Europäischen Wirtschaftsraum
  eingeführt und hier in den Verkehr gebracht hat (Importeur).“
* **§ 1 Abs 2 PHG:** „Kann der Hersteller oder – bei eingeführten Produkten – der Importeur (Abs. 1
  Z 2) nicht festgestellt werden, so haftet jeder Unternehmer, der das Produkt in den Verkehr
  gebracht hat, nach Abs. 1, wenn er nicht dem Geschädigten in angemessener Frist den Hersteller
  beziehungsweise – bei eingeführten Produkten – den Importeur oder denjenigen nennt, der ihm das
  Produkt geliefert hat.“
* **§ 2 PHG:** „Der Schaden durch die Beschädigung einer Sache ist nur zu ersetzen, 1. wenn ihn nicht
  ein Unternehmer erlitten hat, der die Sache überwiegend in seinem Unternehmen verwendet hat, und
  2. überdies nur mit dem 500 Euro übersteigenden Teil.“
* **§ 3 PHG:** „Hersteller (§ 1 Abs. 1 Z 1) ist derjenige, der das Endprodukt, einen Grundstoff oder
  ein Teilprodukt erzeugt hat, sowie jeder, der als Hersteller auftritt, indem er seinen Namen,
  seine Marke oder ein anderes Erkennungszeichen auf dem Produkt anbringt.“
* **§ 4 PHG:** „Produkt ist jede bewegliche körperliche Sache, auch wenn sie ein Teil einer anderen
  beweglichen Sache oder mit einer unbeweglichen Sache verbunden worden ist, einschließlich Energie.“
* **§ 5 PHG:** „(1) Ein Produkt ist fehlerhaft, wenn es nicht die Sicherheit bietet, die man unter
  Berücksichtigung aller Umstände zu erwarten berechtigt ist, besonders angesichts 1. der
  Darbietung des Produkts, 2. des Gebrauchs des Produkts, mit dem billigerweise gerechnet werden
  kann, 3. des Zeitpunkts, zu dem das Produkt in den Verkehr gebracht worden ist. (2) Ein Produkt
  kann nicht allein deshalb als fehlerhaft angesehen werden, weil später ein verbessertes Produkt in
  den Verkehr gebracht worden ist.“
* **§ 6 PHG:** „Ein Produkt ist in den Verkehr gebracht, sobald es der Unternehmer, gleich auf Grund
  welchen Titels, einem anderen in dessen Verfügungsmacht oder zu dessen Gebrauch übergeben hat. Die
  Versendung an den Abnehmer genügt.“
* **§ 7 PHG:** „(1) Behauptet ein Hersteller oder ein Importeur, die Sache nicht in den Verkehr
  gebracht oder nicht als Unternehmer gehandelt zu haben, so obliegt ihm der Beweis. (2) Behauptet
  ein in Anspruch Genommener, daß das Produkt den Fehler, der den Schaden verursacht hat, noch nicht
  hatte, als er es in den Verkehr gebracht hat, so hat er dies als unter Berücksichtigung der
  Umstände wahrscheinlich darzutun.“
* **§ 8 PHG:** „Die Haftung kann nicht durch den Mangel eines Verschuldens, sondern nur durch den
  Nachweis ausgeschlossen werden, daß 1. der Fehler auf eine Rechtsvorschrift oder behördliche
  Anordnung zurückzuführen ist, der das Produkt zu entsprechen hatte, 2. die Eigenschaften des
  Produkts nach dem Stand der Wissenschaft und Technik zu dem Zeitpunkt, zu dem es der in Anspruch
  Genommene in den Verkehr gebracht hat, nicht als Fehler erkannt werden konnten oder 3. – wenn der
  in Anspruch Genommene nur einen Grundstoff oder ein Teilprodukt hergestellt hat – der Fehler durch
  die Konstruktion des Produkts, in welches der Grundstoff oder das Teilprodukt eingearbeitet worden
  ist, oder durch die Anleitungen des Herstellers dieses Produkts verursacht worden ist.“
* **§ 9 PHG:** „Die Ersatzpflicht nach diesem Bundesgesetz kann im voraus weder ausgeschlossen noch
  beschränkt werden.“
* **§ 11 PHG:** „Trifft den Geschädigten oder jemanden, dessen Verhalten er zu vertreten hat, ein
  Verschulden, so ist § 1304 ABGB sinngemäß anzuwenden.“
* **§ 12 Abs 1 Satz 1 PHG:** „Hat ein Ersatzpflichtiger Schadenersatz geleistet und ist der Fehler
  des Produkts weder von ihm noch von einem seiner Leute verursacht worden, so kann er vom Hersteller
  des fehlerhaften Endprodukts, Grundstoffs oder Teilprodukts Rückersatz verlangen.“
* **§ 13 PHG:** „Sofern nach diesem Bundesgesetz bestehende Ersatzansprüche nicht früher verjähren,
  erlöschen sie zehn Jahre nach dem Zeitpunkt, zu dem der Ersatzpflichtige das Produkt in den Verkehr
  gebracht hat, es sei denn, der Geschädigte hat seinen Anspruch inzwischen gerichtlich geltend
  gemacht.“
* **§ 14 PHG:** „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, ist auf die darin
  vorgesehenen Ersatzansprüche das Allgemeine bürgerliche Gesetzbuch anzuwenden.“
* **§ 15 Abs 1 PHG:** „Bestimmungen des Allgemeinen bürgerlichen Gesetzesbuchs und anderer
  Vorschriften, nach denen Schäden in weiterem Umfang oder von anderen Personen als nach diesem
  Bundesgesetz zu ersetzen sind, bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Neufassung (Richtlinie (EU) 2024/2853)

Abgefragt mit `ris.py` und `--datum 2027-01-01` und `--datum 2030-01-01`: Das RIS liefert für § 1 und
alle anderen Paragraphen dieselben Dokumentnummern wie am 5. Dezember 2026, das Gesetz hat 23
Bestimmungen, die letzte Änderung ist BGBl. Nr. 95/1993. Eine Umsetzung der neuen Produkthaftungs-
richtlinie (Software als Produkt) ist im RIS **nicht kundgemacht**; das Modell bildet daher nur die
bestehende Fassung ab.

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu PHG § 1, § 2, § 5 und § 8.
* **OGH RS0111170** (PHG § 1): „Unter Sachschaden ist nicht der am Produkt entstandene Schaden zu
  verstehen, sondern der sogenannte Folgeschaden, den ein Fehler des Produkts an anderen Sachen als
  dem fehlerhaften Produkt verursacht hat. Ein bloßer („reiner“) Vermögensschaden, der schon im
  Rahmen der Produkt-Verschuldenshaftung prinzipiell außer Ansatz bliebe, scheidet aus dem
  Anwendungsbereich des PHG aus.“ (Modell: `Schadenart.erfasst`.)
* **OGH RS0111171** (PHG § 1): Der Ersatz ist „auf die Kosten der Wiederherstellung einer beschädigten
  Sache oder den Ersatz deren Wertes zu beschränken. Für „Sachfolgeschäden“, insbesondere
  entgangenen Gewinn, ist nach dem PHG kein Ersatz zu leisten.“ (Nicht gesondert modelliert: der
  Schaden ist ein Parameter.)
* **OGH RS0114120** (PHG § 1): „Da das Produkthaftpflichtgesetz eine verschuldensunabhängige
  Produkthaftung normiert, ist dem Hersteller der Einwand sorgfältiger Produktion und Kontrolle
  abgeschnitten. Es besteht demgemäß auch die Haftung, wenn ein sogenannter „Ausreißer“ vorliegt
  […].“ (Modell: `Sachverhalt` hat kein Verschuldensfeld, siehe `phg_ohne_verschulden`.)
* **OGH RS0133745** (PHG §§ 1, 4, 5): Das körperliche Exemplar einer Zeitung mit einem unrichtigen
  Gesundheitstipp „ist kein „fehlerhaftes Produkt““. (Der Gedanke steht hinter dem Parameter
  `produkt`.)
* **OGH RS0107605** (PHG §§ 2, 5): „Jede Ersatzpflicht setzt ein fehlerhaftes Produkt voraus. […]
  Ausschlaggebend hiefür sind die berechtigten Sicherheitserwartungen, ein objektiver Maßstab […].
  Was im Einzelfall an Produktsicherheit erwartet werden darf, ist eine Rechtsfrage […].“ (Modell:
  `fehlerhaft` mit dem Parameter `erwartet`.)
* **OGH RS0117224** (PHG § 2 Z 1): „[…] soll bei Sachschäden nicht „jedermann“ in den Schutzbereich
  des Gesetzes fallen, sondern lediglich die Verbraucher (Konsumenten) […].“ (Zu `sachschadenErsatz`.)
* **OGH RS0135248** (PHG § 8 Z 1): „Der Haftungsausschluss des § 8 Z 1 PHG kommt zur Anwendung, wenn
  der Fehler des Produkts auf die Befolgung zwingender Normen zurückzuführen ist, und diese für ihn
  ursächlich sind, das Produkt also „so und nicht anders“ hergestellt werden musste.“
* **OGH RS0126150** (PHG § 8 Z 2): „[…] ist auf den höchsten Stand der Wissenschaft und Technik
  abzustellen, wie er im Zeitpunkt des Inverkehrbringens des betreffenden Produkts existierte.“
* **Anwendung (keine Rechtsprechung):** Die Reihenfolge der Prüfung, die Verrechnung des Selbstbehalts
  vor dem Mitverschulden und die Zeiteinheit „Monat“ sind Modellannahmen.

## Befunde

* **Haftung ohne Verschulden, aber nicht ohne Fehler (`phg_ohne_verschulden`):** Bei fehlerhaftem
  Produkt, Inverkehrbringen, ursächlichem Fehler und Körperverletzung haftet der Hersteller auf den
  ganzen Schaden, auch wenn ihn kein Verschulden trifft, während § 1295 ABGB bei fehlendem
  Verschulden keinen Anspruch gibt (`Ergebnis.keinVerschulden`). Das gilt nur, wenn kein
  Haftungsausschluss nach § 8 nachgewiesen ist.
* **Der Händler haftet nur nachrangig (`haendler_haftet_gdw`):** Er haftet genau dann, wenn Hersteller
  (Importeur) nicht festgestellt werden kann und er niemanden in angemessener Frist nennt. Wer als
  Hersteller auftritt (Eigenmarke), haftet dagegen immer (`eigenmarke_haftet_wie_hersteller`).
* **Der Selbstbehalt gilt nur bei Sachschäden (`selbstbehalt_nur_bei_sachschaeden`):** Von einem
  Sachschaden ist ein Teil von 500 Euro nicht zu ersetzen; bei Sachschäden unternehmerisch genutzter
  Sachen entfällt der Ersatz ganz (`sachschaden_unternehmer_kein_ersatz`). Personenschäden sind ohne
  Selbstbehalt zu ersetzen.
* **Schaden am Produkt selbst und reiner Vermögensschaden: nicht vom PHG erfasst
  (`abgb_fuellt_luecke`):** Dafür bleiben ABGB und Gewährleistung, § 15 Abs 1 PHG.
* **Zehn Jahre sind eine Höchstfrist (`klagbar_hoechstens_zehn_jahre`):** Auch wenn die dreijährige
  Frist des § 1489 ABGB (über § 14 PHG) noch nicht abgelaufen wäre, erlischt der Anspruch zehn Jahre
  nach dem Inverkehrbringen, außer er wurde bis dahin gerichtlich geltend gemacht
  (`erloeschen_trotz_laufender_verjaehrung`). Die Verschuldenshaftung nach ABGB kann dann noch
  bestehen (`phg_erloschen_abgb_nicht_verjaehrt`).
* **Keine Vorabklausel (`klausel_aendert_nichts`):** Ein im Voraus vereinbarter Ausschluss oder
  Höchstbetrag ändert am Ersatz nichts (§ 9).
* **Äußerste Grenzen im Vergleich (`phg_laenger_als_gewaehrleistung`):** Im Verbraucherkauf beweglicher
  Neuware dauert die Gewährleistungsfrist 24 Monate (ab Übergabe), die äußerste Grenze des PHG liegt bei
  120 Monaten (Erlöschen zehn Jahre nach dem Inverkehrbringen durch den Ersatzpflichtigen). Das sind
  verschiedene Dinge: Die 120 Monate sind keine Frist, in der man sicher klagen kann, denn die Verjährung
  nach § 1489 ABGB (über § 14 PHG) beträgt nur drei Jahre ab Kenntnis (`klagbar`); und das PHG deckt nur
  Folgeschäden an anderen Sachen und Personen, nicht den Mangel am Produkt selbst.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Zeitpunkte sind ganze Monate; „zehn Jahre“ sind 120
Monate, die Klage ist rechtzeitig, wenn sie spätestens im letzten Monat der Frist erhoben wird (wie in
`ABGB.Schadenersatz.verjaehrt`). (3) Fehler, Kausalität, Inverkehrbringen und die Tatsachen des § 8
sind Parameter des Aufrufers; die Parameter `rechtsvorschrift`, `standDerWissenschaft` und
`teilprodukt` gelten nur, wenn der in Anspruch Genommene den Nachweis erbracht hat (§ 8). (4) Der
Selbstbehalt (500 Euro) wird vor dem Mitverschulden (§ 11 mit § 1304 ABGB) abgezogen; die Reihenfolge
ist im Gesetz nicht geregelt.

## Nicht modelliert

* Die Solidarhaftung (§ 10), der Rückgriff im Einzelnen (§ 12 Abs 2 und 3; modelliert ist nur Abs 1
  Satz 1), die Deckungsvorsorge (§ 16), das Übergangsrecht (§ 19), der Importeur nach § 17 und der
  Ausschluss für nukleare Ereignisse (§ 15 Abs 2).
* Was ein Fehler ist: die Wertung der Sicherheitserwartung (§ 5 Abs 1 Z 1 bis 3) ist ein Parameter;
  die Rechtsprechung dazu ist umfangreich (etwa RS0107610, RS0071549), hier nicht ausgewertet.
* Die Höhe des Schadens (Schmerzengeld, Heilungskosten, `ABGB/Schadenersatz`), Unterbrechung und
  Hemmung der Verjährung, Ansprüche aus Gewährleistung im Einzelnen und die Haftung des Verkäufers
  aus Vertrag (§ 1298 ABGB, nur im Fall 4.12 angesprochen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PHG.Haftung

/-! ## Haftende (§§ 1, 3, 6, 7 Abs 1) -/

/-- Rolle eines Beteiligten in der Lieferkette (§ 1 Abs 1 und 2, § 3). -/
inductive Rolle where
  /-- § 3 Satz 1: erzeugt das Endprodukt, einen Grundstoff oder ein Teilprodukt. -/
  | hersteller
  /-- § 3 letzter Teil: tritt als Hersteller auf, indem er Namen, Marke oder anderes Erkennungszeichen
      anbringt (Eigenmarke, „Quasi-Hersteller“). -/
  | quasiHersteller
  /-- § 1 Abs 1 Z 2: führt das Produkt zum Vertrieb in den EWR ein (Importeur). -/
  | importeur
  /-- § 1 Abs 2: Unternehmer, der das Produkt nur in den Verkehr bringt (Händler). -/
  | haendler
  /-- Kein Unternehmer (etwa Privatverkauf): § 1 Abs 1 verlangt einen Unternehmer. -/
  | nichtUnternehmer
  deriving DecidableEq, Repr

/-- Rolle aus den Tatsachen: Wer nicht als Unternehmer handelt, ist `nichtUnternehmer` (§ 7 Abs 1:
    dafür trägt der Hersteller oder Importeur die Beweislast). Wer erzeugt hat, ist Hersteller
    (§ 3 Satz 1); wer sein Zeichen anbringt, ohne zu erzeugen, Quasi-Hersteller (§ 3); wer in den EWR
    einführt, Importeur (§ 1 Abs 1 Z 2); jeder andere Unternehmer in der Kette ist Händler. -/
def rolleVon (unternehmer erzeugt zeichenAngebracht eingefuehrtInEwr : Bool) : Rolle :=
  if !unternehmer then .nichtUnternehmer
  else if erzeugt then .hersteller
  else if zeichenAngebracht then .quasiHersteller
  else if eingefuehrtInEwr then .importeur
  else .haendler

/-- § 6: in den Verkehr gebracht ist ein Produkt, sobald es der Unternehmer einem anderen in dessen
    Verfügungsmacht oder zu dessen Gebrauch übergeben hat; die Versendung an den Abnehmer genügt. -/
def inVerkehrGebracht (uebergeben versandt : Bool) : Bool := uebergeben || versandt

/-- § 1 Abs 1 und 2: Haftet der Beteiligte (ein Unternehmer, der das Produkt in den Verkehr gebracht
    hat) für den Schaden? Hersteller, Quasi-Hersteller und Importeur immer; der Händler nur, wenn der
    Hersteller (bei eingeführten Produkten der Importeur) nicht festgestellt werden kann und er ihn
    oder seinen Lieferanten nicht in angemessener Frist nennt; ein Nichtunternehmer nie. -/
def haftetAls (r : Rolle) (herstellerFeststellbar nenntVormann : Bool) : Bool :=
  match r with
  | .hersteller => true
  | .quasiHersteller => true
  | .importeur => true
  | .haendler => !herstellerFeststellbar && !nenntVormann
  | .nichtUnternehmer => false

/-- Befund (§ 1 Abs 2): Der Händler haftet genau dann, wenn der Hersteller nicht festgestellt werden
    kann und er in angemessener Frist weder ihn noch seinen Lieferanten nennt. -/
theorem haendler_haftet_gdw (f n : Bool) :
    haftetAls .haendler f n = true ↔ (f = false ∧ n = false) := by
  cases f <;> cases n <;> simp [haftetAls]

/-- Befund (§ 3 mit § 1 Abs 1): Wer als Unternehmer ohne zu erzeugen seinen Namen oder seine Marke auf
    das Produkt setzt, haftet wie der Hersteller, auch wenn der wahre Hersteller bekannt ist und er ihn
    nennt. -/
theorem eigenmarke_haftet_wie_hersteller (erzeugt eingefuehrt f n : Bool) (h : erzeugt = false) :
    haftetAls (rolleVon true erzeugt true eingefuehrt) f n = true := by
  simp [rolleVon, haftetAls, h]

/-- Befund (§ 1 Abs 1): Ein Nichtunternehmer haftet nach dem PHG nie. -/
theorem nichtunternehmer_haftet_nie (erzeugt z e f n : Bool) :
    haftetAls (rolleVon false erzeugt z e) f n = false := by
  simp [rolleVon, haftetAls]

/-- Beispiele: jeder Ausgang ist erreichbar. Der Händler haftet, wenn er den Hersteller nicht nennt
    und dieser nicht festgestellt werden kann; er haftet nicht, wenn er nennt oder der Hersteller
    feststellbar ist. -/
example :
    haftetAls .haendler false false = true ∧ haftetAls .haendler false true = false ∧
    haftetAls .haendler true false = false ∧ haftetAls .hersteller true true = true ∧
    haftetAls .nichtUnternehmer false false = false ∧
    rolleVon true false false true = .importeur ∧ rolleVon true false true true = .quasiHersteller ∧
    rolleVon true true false false = .hersteller ∧ rolleVon true false false false = .haendler ∧
    inVerkehrGebracht false true = true ∧ inVerkehrGebracht false false = false := by
  decide

/-! ## Fehler (§ 5) -/

/-- § 5 Abs 1: Ein Produkt ist fehlerhaft, wenn es nicht die Sicherheit bietet, die man zu erwarten
    berechtigt ist. Die erwartbare Sicherheit (unter Berücksichtigung aller Umstände, besonders
    Darbietung, Gebrauch und Zeitpunkt des Inverkehrbringens) ist unbestimmt und daher ein Parameter
    (Rechtsfrage, RS0107605); `geboten` ist die tatsächlich gebotene Sicherheit auf derselben
    Ordnungsskala. -/
def fehlerhaft (erwartet geboten : Nat) : Bool := decide (geboten < erwartet)

/-- § 5 Abs 2: Dass später ein verbessertes Produkt in den Verkehr gebracht wird, begründet allein
    keinen Fehler; es ändert nichts an der Beurteilung des früheren Produkts. -/
def fehlerhaftNachVerbesserung (erwartet geboten : Nat) (_spaeterVerbessertesProdukt : Bool) : Bool :=
  fehlerhaft erwartet geboten

/-- Befund (§ 5 Abs 2): Ein später in den Verkehr gebrachtes verbessertes Produkt ändert die
    Fehlerbeurteilung nie. -/
theorem verbessertes_produkt_aendert_nichts (erwartet geboten : Nat) (b b' : Bool) :
    fehlerhaftNachVerbesserung erwartet geboten b = fehlerhaftNachVerbesserung erwartet geboten b' :=
  rfl

/-- Beispiele: Ein Akku mit Sicherheitsstufe 2, wo Stufe 5 zu erwarten ist, ist fehlerhaft; mit
    Stufe 5 nicht. -/
example : fehlerhaft 5 2 = true ∧ fehlerhaft 5 5 = false ∧ fehlerhaft 5 7 = false := by decide

/-! ## Schaden und Selbstbehalt (§§ 1, 2) -/

/-- Art des Schadens (§ 1 Abs 1 mit RS0111170). -/
inductive Schadenart where
  /-- Ein Mensch wurde getötet. -/
  | tod
  /-- Ein Mensch wurde am Körper verletzt. -/
  | koerperverletzung
  /-- Ein Mensch wurde an der Gesundheit geschädigt. -/
  | gesundheitsschaden
  /-- Eine von dem Produkt verschiedene körperliche Sache wurde beschädigt (Folgeschaden). -/
  | sachschadenAnAndererSache
  /-- Der Schaden ist am fehlerhaften Produkt selbst entstanden (RS0111170: kein Sachschaden). -/
  | schadenAmProduktSelbst
  /-- Bloßer („reiner“) Vermögensschaden (RS0111170: scheidet aus). -/
  | reinerVermoegensschaden
  deriving DecidableEq, Repr

/-- Welche Schäden § 1 Abs 1 ersetzt: Tod, Körperverletzung, Gesundheitsschaden und Beschädigung einer
    anderen körperlichen Sache. -/
def Schadenart.erfasst : Schadenart → Bool
  | .tod => true
  | .koerperverletzung => true
  | .gesundheitsschaden => true
  | .sachschadenAnAndererSache => true
  | .schadenAmProduktSelbst => false
  | .reinerVermoegensschaden => false

/-- Selbstbehalt bei Sachschäden in Cent (§ 2 Z 2: 500 Euro). -/
def selbstbehaltCent : Nat := 50000

/-- § 2: Der Schaden durch die Beschädigung einer Sache ist nicht zu ersetzen, wenn ihn ein
    Unternehmer erlitten hat, der die Sache überwiegend in seinem Unternehmen verwendet hat (Z 1),
    und sonst nur mit dem 500 Euro übersteigenden Teil (Z 2). -/
def sachschadenErsatz (schadenCent : Nat) (unternehmerImUnternehmen : Bool) : Nat :=
  if unternehmerImUnternehmen then 0 else schadenCent - selbstbehaltCent

/-- Befund (§ 2 Z 2): Bei einem Sachschaden bis 500 Euro gibt es nichts, darüber nur den
    übersteigenden Teil; der Ersatz ist nie größer als der Schaden. -/
theorem sachschaden_selbstbehalt (schaden : Nat) (u : Bool) :
    sachschadenErsatz schaden u ≤ schaden ∧
    (schaden ≤ selbstbehaltCent → sachschadenErsatz schaden u = 0) := by
  unfold sachschadenErsatz selbstbehaltCent
  cases u <;> simp <;> omega

/-- Befund (§ 2 Z 1): Hat ein Unternehmer die Sache überwiegend in seinem Unternehmen verwendet,
    gibt es für den Sachschaden nichts, egal wie hoch er ist. -/
theorem sachschaden_unternehmer_kein_ersatz (schaden : Nat) :
    sachschadenErsatz schaden true = 0 := by
  simp [sachschadenErsatz]

/-! ## Der Anspruch (§§ 1, 2, 4 bis 8) -/

/-- Die Haftungsausschlüsse des § 8 (nur durch Nachweis, nicht durch Mangel eines Verschuldens). -/
inductive Ausschluss where
  /-- § 8 Z 1: Der Fehler ist auf eine Rechtsvorschrift oder behördliche Anordnung zurückzuführen,
      der das Produkt zu entsprechen hatte (RS0135248: „so und nicht anders“). -/
  | rechtsvorschrift
  /-- § 8 Z 2: Der Fehler war nach dem Stand der Wissenschaft und Technik beim Inverkehrbringen nicht
      erkennbar (Entwicklungsrisiko, RS0126150: höchster Stand). -/
  | standDerWissenschaft
  /-- § 8 Z 3: Nur Grundstoff oder Teilprodukt hergestellt, Fehler durch Konstruktion oder Anleitung
      des Endherstellers verursacht. -/
  | teilprodukt
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Produkthaftungsanspruchs. Jedes Merkmal ist ein Parameter des Aufrufers
    (Tatsachenfeststellung, Beweis oder rechtliche Wertung). Es gibt bewusst **kein**
    Verschuldensfeld (§ 8, RS0114120). -/
structure Sachverhalt where
  /-- § 4: bewegliche körperliche Sache (auch Energie). -/
  produkt : Bool
  /-- § 5: Das Produkt ist fehlerhaft (siehe `fehlerhaft`). -/
  fehlerhaft : Bool
  /-- Der Fehler hat den Schaden verursacht (§ 1 Abs 1: „durch den Fehler“). -/
  verursacht : Bool
  /-- Art des Schadens. -/
  art : Schadenart
  /-- Höhe des Schadens in Cent (vor Selbstbehalt und Mitverschulden). -/
  schadenCent : Nat
  /-- § 2 Z 1: Der Geschädigte ist Unternehmer und verwendete die Sache überwiegend in seinem
      Unternehmen (nur bei Sachschäden erheblich). -/
  unternehmerImUnternehmen : Bool
  /-- § 6, § 7 Abs 1: Das Produkt wurde in den Verkehr gebracht (Beweislast des Herstellers oder
      Importeurs für das Gegenteil). -/
  imVerkehr : Bool
  /-- § 7 Abs 2: Der in Anspruch Genommene hat als wahrscheinlich dargetan, dass das Produkt den
      Fehler beim Inverkehrbringen noch nicht hatte. -/
  fehlerErstSpaeterWahrscheinlich : Bool
  /-- § 8 Z 1: nachgewiesen. -/
  nachweisRechtsvorschrift : Bool := false
  /-- § 8 Z 2: nachgewiesen. -/
  nachweisStandDerWissenschaft : Bool := false
  /-- § 8 Z 3: nachgewiesen. -/
  nachweisTeilprodukt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. „Keine Haftung nach dem PHG“ heißt nicht „kein Ersatz“: andere
    Anspruchsgrundlagen bleiben nach § 15 Abs 1 unberührt. -/
inductive Ergebnis where
  /-- Keine bewegliche körperliche Sache (§ 4). -/
  | keinProdukt
  /-- Kein Fehler im Sinn des § 5. -/
  | keinFehler
  /-- Der Fehler hat den Schaden nicht verursacht. -/
  | nichtVerursacht
  /-- Schadenart wird vom PHG nicht erfasst (Schaden am Produkt selbst, reiner Vermögensschaden). -/
  | schadenartNichtErfasst
  /-- Das Produkt wurde nicht in den Verkehr gebracht (§ 1 Abs 1, § 6). -/
  | nichtInVerkehrGebracht
  /-- Der Fehler war beim Inverkehrbringen wahrscheinlich noch nicht vorhanden (§ 7 Abs 2). -/
  | fehlerErstSpaeter
  /-- Haftungsausschluss nach § 8. -/
  | ausgeschlossen (grund : Ausschluss)
  /-- Haftung dem Grunde nach; Ersatz in Cent vor Mitverschulden (nach § 2). Auch 0 möglich:
      Sachschaden unter dem Selbstbehalt oder bei Unternehmer. -/
  | haftet (ersatzCent : Nat)
  deriving DecidableEq, Repr

/-- Der Ersatzbetrag dem Grunde nach: Personenschäden voll; Sachschäden nach § 2. -/
def betrag (s : Sachverhalt) : Nat :=
  match s.art with
  | .sachschadenAnAndererSache => sachschadenErsatz s.schadenCent s.unternehmerImUnternehmen
  | _ => s.schadenCent

/-- Prüfung eines Anspruchs nach §§ 1, 2, 4 bis 8, in dieser Reihenfolge: Produkt, Fehler, erfasste
    Schadenart, Ursächlichkeit, Inverkehrbringen, Fehler erst später (§ 7 Abs 2), Haftungsausschlüsse
    (§ 8 Z 1 bis 3), dann der Betrag. Wer ist Haftender, regelt `haftetAls`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if !s.produkt then .keinProdukt
  else if !s.fehlerhaft then .keinFehler
  else if !s.art.erfasst then .schadenartNichtErfasst
  else if !s.verursacht then .nichtVerursacht
  else if !s.imVerkehr then .nichtInVerkehrGebracht
  else if s.fehlerErstSpaeterWahrscheinlich then .fehlerErstSpaeter
  else if s.nachweisRechtsvorschrift then .ausgeschlossen .rechtsvorschrift
  else if s.nachweisStandDerWissenschaft then .ausgeschlossen .standDerWissenschaft
  else if s.nachweisTeilprodukt then .ausgeschlossen .teilprodukt
  else .haftet (betrag s)

/-- Befund (§ 2): Der Ersatz ist nie größer als der Schaden. -/
theorem betrag_le_schaden (s : Sachverhalt) : betrag s ≤ s.schadenCent := by
  unfold betrag
  cases h : s.art <;> simp
  exact (sachschaden_selbstbehalt _ _).1

/-- Befund (§ 2 Z 2, nur Sachschäden): Bei Personenschäden gibt es keinen Selbstbehalt, bei einem
    Sachschaden über 500 Euro, den kein Unternehmer im Unternehmen erlitten hat, fehlen genau 500
    Euro. -/
theorem selbstbehalt_nur_bei_sachschaeden (s : Sachverhalt) (hu : s.unternehmerImUnternehmen = false)
    (hs : selbstbehaltCent ≤ s.schadenCent) :
    (s.art.erfasst = true ∧ s.art ≠ .sachschadenAnAndererSache → betrag s = s.schadenCent) ∧
    (s.art = .sachschadenAnAndererSache → betrag s + selbstbehaltCent = s.schadenCent) := by
  unfold betrag
  constructor
  · intro ⟨_, h⟩
    cases ha : s.art <;> simp_all
  · intro h
    simp only [h, sachschadenErsatz, hu]
    simp
    omega

/-- Ersatz an den Geschädigten nach Mitverschulden (§ 11 mit § 1304 ABGB, Teilung aus
    `ABGB.Schadenersatz.ersatz`). Bei jedem Ergebnis außer `haftet` ist der Ersatz nach dem PHG 0. -/
def ersatzFuer (s : Sachverhalt) (anteil : ABGB.Schadenersatz.Anteil) : Nat :=
  match pruefe s with
  | .haftet n => ABGB.Schadenersatz.ersatz n anteil
  | _ => 0

/-- Befund (§ 11): Der Ersatz nach Mitverschulden ist nie größer als der Schaden. -/
theorem ersatz_nie_ueber_schaden (s : Sachverhalt) (a : ABGB.Schadenersatz.Anteil) :
    ersatzFuer s a ≤ s.schadenCent := by
  unfold ersatzFuer
  cases h : pruefe s with
  | haftet n =>
    simp only
    have hn : n ≤ s.schadenCent := by
      have := betrag_le_schaden s
      unfold pruefe at h
      repeat' split at h
      all_goals first | contradiction | (injection h with h; omega)
    have := (ABGB.Schadenersatz.mitverschulden_summe n a).2
    omega
  | _ => simp

/-- Der E-Bike-Akku: fehlerhaft (Sicherheit 2 statt der erwarteten 5, `fehlerhaft`), im Verkehr,
    ursächlich für den Brand der Garage (Sachschaden 20 000 Euro), die Garage gehört einer Privatperson. -/
def akkuBrand : Sachverhalt :=
  { produkt := true, fehlerhaft := fehlerhaft 5 2, verursacht := true,
    art := .sachschadenAnAndererSache, schadenCent := 2000000, unternehmerImUnternehmen := false,
    imVerkehr := true, fehlerErstSpaeterWahrscheinlich := false }

/-- Beispiele: jeder Ausgang der Prüfung ist erreichbar. -/
example :
    pruefe akkuBrand = .haftet 1950000 ∧
    pruefe { akkuBrand with produkt := false } = .keinProdukt ∧
    pruefe { akkuBrand with fehlerhaft := false } = .keinFehler ∧
    pruefe { akkuBrand with art := .schadenAmProduktSelbst } = .schadenartNichtErfasst ∧
    pruefe { akkuBrand with art := .reinerVermoegensschaden } = .schadenartNichtErfasst ∧
    pruefe { akkuBrand with verursacht := false } = .nichtVerursacht ∧
    pruefe { akkuBrand with imVerkehr := false } = .nichtInVerkehrGebracht ∧
    pruefe { akkuBrand with fehlerErstSpaeterWahrscheinlich := true } = .fehlerErstSpaeter ∧
    pruefe { akkuBrand with nachweisRechtsvorschrift := true } = .ausgeschlossen .rechtsvorschrift ∧
    pruefe { akkuBrand with nachweisStandDerWissenschaft := true }
      = .ausgeschlossen .standDerWissenschaft ∧
    pruefe { akkuBrand with nachweisTeilprodukt := true } = .ausgeschlossen .teilprodukt ∧
    pruefe { akkuBrand with unternehmerImUnternehmen := true } = .haftet 0 ∧
    pruefe { akkuBrand with art := .koerperverletzung } = .haftet 2000000 := by
  decide

/-- Beispiele zum Mitverschulden: Trägt die Eigentümerin ein Viertel selbst (etwa weil sie den Akku
    unbeaufsichtigt an einem Verlängerungskabel laden ließ), bleibt von 19 500 Euro ein Ersatz von
    14 625 Euro. -/
example : ersatzFuer akkuBrand (some (1, 4)) = 1462500 := by decide

/-! ## Verhältnis zum ABGB (§ 14, § 15 Abs 1) -/

/-- Derselbe Vorfall nach § 1295 Abs 1 ABGB: Schaden, Ursächlichkeit und Rechtswidrigkeit sind
    gegeben (Annahme), offen ist der Verschuldensgrad. -/
def abgbAnspruch (g : ABGB.Schadenersatz.Verschuldensgrad) : ABGB.Schadenersatz.Ergebnis :=
  ABGB.Schadenersatz.pruefe ⟨true, true, true, g⟩

/-- Befund (§ 1 PHG, RS0114120 gegen § 1295 ABGB): Bei fehlerhaftem Produkt, Inverkehrbringen, Ursäch-
    lichkeit und Körperverletzung haftet der Hersteller auf den ganzen Schaden, wenn kein
    Haftungsausschluss nachgewiesen ist und das Gegenteil nicht wahrscheinlich ist, **ohne**
    Verschulden; § 1295 ABGB gibt bei fehlendem Verschulden keinen Anspruch. -/
theorem phg_ohne_verschulden (s : Sachverhalt) (hp : s.produkt = true) (hf : s.fehlerhaft = true)
    (hv : s.verursacht = true) (hk : s.art = .koerperverletzung) (hi : s.imVerkehr = true)
    (hsp : s.fehlerErstSpaeterWahrscheinlich = false) (h1 : s.nachweisRechtsvorschrift = false)
    (h2 : s.nachweisStandDerWissenschaft = false) (h3 : s.nachweisTeilprodukt = false) :
    pruefe s = .haftet s.schadenCent ∧ abgbAnspruch .keines = .keinVerschulden := by
  refine ⟨?_, by decide⟩
  simp [pruefe, betrag, hp, hf, hv, hk, hi, hsp, h1, h2, h3, Schadenart.erfasst]

/-- Befund (§ 15 Abs 1 PHG): Schaden am Produkt selbst und reiner Vermögensschaden erfasst das PHG
    nicht (RS0111170), das ABGB (hier bei leichter Fahrlässigkeit des Herstellers) aber schon. -/
theorem abgb_fuellt_luecke (s : Sachverhalt) (hp : s.produkt = true) (hf : s.fehlerhaft = true)
    (ha : s.art = .schadenAmProduktSelbst ∨ s.art = .reinerVermoegensschaden) :
    pruefe s = .schadenartNichtErfasst ∧ abgbAnspruch .leicht = .ersatzpflichtig := by
  refine ⟨?_, by decide⟩
  rcases ha with ha | ha <;> simp [pruefe, hp, hf, ha, Schadenart.erfasst]

/-! ## Unabdingbarkeit (§ 9) -/

/-- Eine im Voraus getroffene Vereinbarung über die Ersatzpflicht nach dem PHG (§ 9). -/
inductive Vorabklausel where
  /-- Die Ersatzpflicht wird ausgeschlossen. -/
  | ausschluss
  /-- Die Ersatzpflicht wird auf einen Höchstbetrag in Cent beschränkt. -/
  | hoechstbetrag (cent : Nat)
  deriving DecidableEq, Repr

/-- § 9: Die Ersatzpflicht kann im Voraus weder ausgeschlossen noch beschränkt werden: keine
    Vorabklausel ist wirksam. -/
def klauselWirksam : Vorabklausel → Bool := fun _ => false

/-- Der Ersatz bei vereinbarter Vorabklausel (`none`: keine Klausel). -/
def ersatzMitKlausel (ersatz : Nat) (k : Option Vorabklausel) : Nat :=
  match k with
  | some c => if klauselWirksam c then 0 else ersatz
  | none => ersatz

/-- Befund (§ 9): Keine Vorabklausel ändert den Ersatz. -/
theorem klausel_aendert_nichts (ersatz : Nat) (k : Option Vorabklausel) :
    ersatzMitKlausel ersatz k = ersatz := by
  cases k <;> simp [ersatzMitKlausel, klauselWirksam]

/-! ## Rückgriff (§ 12 Abs 1 Satz 1) -/

/-- § 12 Abs 1 Satz 1: Wer Schadenersatz geleistet hat und den Fehler weder selbst noch durch seine
    Leute verursacht hat, kann vom Hersteller des fehlerhaften End-, Grund- oder Teilprodukts
    Rückersatz verlangen. -/
def rueckgriffGegenHersteller (hatErsetzt fehlerVonIhmOderLeutenVerursacht : Bool) : Bool :=
  hatErsetzt && !fehlerVonIhmOderLeutenVerursacht

/-- Beispiele: Der Händler, der ersetzt hat, kann zurückgreifen; wer den Fehler selbst
    verursacht hat oder nichts ersetzt hat, nicht. -/
example :
    rueckgriffGegenHersteller true false = true ∧ rueckgriffGegenHersteller true true = false ∧
    rueckgriffGegenHersteller false false = false := by
  decide

/-! ## Erlöschen und Verjährung (§ 13, § 14 mit § 1489 ABGB) -/

/-- Zehn Jahre in Monaten (§ 13). -/
def erloeschensfristMonate : Nat := 120

/-- § 13: Der Anspruch erlischt zehn Jahre nach dem Inverkehrbringen, außer der Geschädigte hat ihn
    inzwischen gerichtlich geltend gemacht. Im Modell: `verkehr` Monat des Inverkehrbringens, `klage`
    Monat der Klage; erloschen, wenn die Klage nach dem letzten Monat der Frist erhoben wird. -/
def erloschen (verkehr klage : Nat) : Bool := decide (verkehr + erloeschensfristMonate < klage)

/-- Der Anspruch ist (auch im Monat `klage`) noch klagbar, wenn er weder erloschen (§ 13) noch nach
    der Frist des § 1489 ABGB verjährt ist (§ 14: das PHG regelt die Verjährung selbst nicht, daher
    gilt das ABGB). -/
def klagbar (verkehr : Nat) (f : ABGB.Schadenersatz.Verjaehrungsfall) (klage : Nat) : Bool :=
  !erloschen verkehr klage && !ABGB.Schadenersatz.verjaehrt f klage

/-- Befund (§ 13): Zehn Jahre sind eine Höchstfrist: Klagbar ist ein Anspruch nur, wenn die Klage
    spätestens im Monat `verkehr + 120` erhoben wird, und er ist nicht verjährt. -/
theorem klagbar_hoechstens_zehn_jahre (verkehr klage : Nat) (f : ABGB.Schadenersatz.Verjaehrungsfall)
    (h : klagbar verkehr f klage = true) :
    klage ≤ verkehr + 120 ∧ ABGB.Schadenersatz.verjaehrt f klage = false := by
  simp only [klagbar, erloschen, erloeschensfristMonate, Bool.and_eq_true, Bool.not_eq_true'] at h
  have h1 := of_decide_eq_false h.1
  exact ⟨by omega, h.2⟩

/-- Befund (§ 13, § 1489 ABGB): Auch wenn die dreijährige Verjährung noch läuft (Schaden und Kenntnis
    im Monat 130, Klage im Monat 135, Inverkehrbringen im Monat 0), ist der Anspruch erloschen. -/
theorem erloeschen_trotz_laufender_verjaehrung :
    ABGB.Schadenersatz.verjaehrt ⟨130, some 130, false⟩ 135 = false ∧
    erloschen 0 135 = true ∧ klagbar 0 ⟨130, some 130, false⟩ 135 = false := by
  decide

/-- Befund (§ 15 Abs 1): Der Produkthaftungsanspruch ist im selben Fall erloschen, die Klage aus
    Verschulden nach ABGB aber nicht verjährt (hier bei Kenntnis im Monat 130 und Klage im Monat 135).
    Ob ein Verschulden vorliegt, ist damit nicht gesagt. -/
theorem phg_erloschen_abgb_nicht_verjaehrt :
    erloschen 0 135 = true ∧ ABGB.Schadenersatz.verjaehrt ⟨130, some 130, false⟩ 135 = false := by
  decide

/-- Beispiele: Klage genau im Monat 120 rechtzeitig, im Monat 121 erloschen; ohne Klage bleibt der
    Anspruch bei Kenntnis im Monat 10 und Klage im Monat 30 klagbar, im Monat 47 ist er verjährt. -/
example :
    erloschen 0 120 = false ∧ erloschen 0 121 = true ∧
    klagbar 0 ⟨5, some 10, false⟩ 30 = true ∧ klagbar 0 ⟨5, some 10, false⟩ 47 = false := by
  decide

/-! ## Vergleich mit der Gewährleistung -/

/-- Befund: Im Verbraucherkauf beweglicher Neuware läuft die Gewährleistungsfrist 24 Monate
    (`FAGG.Verbraucherkauf`), die äußerste Grenze des PHG (Erlöschen) liegt erst bei 120 Monaten. Die
    beiden Zahlen sind nicht gleichartig: Das Erlöschen ist nur eine Obergrenze neben der dreijährigen
    Verjährung ab Kenntnis (`klagbar`), und die Gewährleistung betrifft den Mangel der Sache selbst, das
    PHG nur Folgeschäden an anderen Sachen und Personen (`abgb_fuellt_luecke`). -/
theorem phg_laenger_als_gewaehrleistung :
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    24 < erloeschensfristMonate := by
  decide

end AustrianLawLean.PHG.Haftung
