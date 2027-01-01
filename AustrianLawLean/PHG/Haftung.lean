import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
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
* **§ 13 PHG in der Fassung vor BGBl. Nr. 95/1993 (`NOR12034530`):** „Sofern nach diesem Bundesgesetz bestehende Ersatzansprüche nicht früher
  verjähren, verjähren sie 10 Jahre nach dem Zeitpunkt, zu dem der Ersatzpflichtige das Produkt in den Verkehr gebracht hat.“
* **§ 18 PHG (`NOR12034535`):** „Dieses Bundesgesetz tritt mit 1. Juli 1988 in Kraft.“
* **§ 19 PHG (`NOR12034536`):** „Dieses Bundesgesetz ist auf Schäden durch Produkte, die vor seinem Inkrafttreten in den Verkehr gebracht worden
  sind, nicht anzuwenden.“
* **§ 19a Abs 2 PHG (`NOR40022052`):** „Die Neufassung dieser Bestimmungen ist auf Schäden durch Produkte, die vor dem im Abs. 1 genannten
  Zeitpunkt in Verkehr gebracht worden sind, nicht anzuwenden.“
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
richtlinie (Software als Produkt) ist im RIS **nicht kundgemacht** (Stand 22. 12. 2026), obwohl die Umsetzungsfrist am 9. Dezember 2026
abgelaufen ist (Art 22 Abs 1). Das Modell bildet nur die bestehende Fassung ab. Die neue Richtlinie gilt für Produkte, die ‚nach dem 9.
Dezember 2026 in Verkehr gebracht oder in Betrieb genommen werden‘ (Art 2 Abs 1). Ihre Ausschlussfrist beträgt zehn Jahre, aber 25 Jahre,
wenn die geschädigte Person ‚aufgrund der Latenzzeit einer Körperverletzung‘ nicht innerhalb von zehn Jahren ein Verfahren einleiten konnte
(Art 17). Welche Regel das österreichische Recht für solche Produkte treffen wird, steht nicht fest: Nach den zehn Jahren sagt `erloschen`
für sie `offen` (`richtlinie_2024_offen`).

Nachtrag (30. Dezember 2026): Im RIS (Applikation RegV) liegt die Regierungsvorlage eines Produkthaftungsgesetzes 2027 vor; nach Presseberichten
hat sie der Ministerrat am 9. Dezember 2026 beschlossen, der Nationalrat noch nicht. Nach ihrem § 19 gilt das neue Gesetz ab 1. April 2027 für
Produkte, die nach dem 31. März 2027 in Verkehr gebracht oder in Betrieb genommen werden; nach § 20 bleibt das Gesetz von 1988 für frühere
Produkte anwendbar. Gelesen wurden die §§ 1 bis 2 (Anfang) und 16 bis 21 der Vorlage, nicht die Erläuterungen. Das Modell ändert das nicht.

Nachtrag (1. Jänner 2027): Keine Kundmachung. Alle 156 Einträge des Bundesgesetzblatts seit 1. Dezember 2026 (RIS) sind nach
Titeln durchgesehen; kein Produkthaftungsgesetz ist darunter. Ob der Nationalrat inzwischen beschlossen hat, ist nicht geprüft.

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu PHG § 1, § 2, § 5 und § 8.
* **OGH RS0111170** (PHG § 1): »Unter Sachschaden ist nicht der am Produkt entstandene Schaden zu
  verstehen, sondern der sogenannte Folgeschaden, den ein Fehler des Produkts an anderen Sachen als
  dem fehlerhaften Produkt verursacht hat. Ein bloßer („reiner“) Vermögensschaden, der schon im
  Rahmen der Produkt-Verschuldenshaftung prinzipiell außer Ansatz bliebe, scheidet aus dem
  Anwendungsbereich des PHG aus.« (Modell: `Schadenart.erfasst`.)
* **OGH RS0111171** (PHG § 1): Der Ersatz ist »auf die Kosten der Wiederherstellung einer beschädigten
  Sache oder den Ersatz deren Wertes zu beschränken. Für „Sachfolgeschäden“, insbesondere
  entgangenen Gewinn, ist nach dem PHG kein Ersatz zu leisten.« (Nicht gesondert modelliert: der
  Schaden ist ein Parameter.)
* **OGH RS0114120** (PHG § 1): »Da das Produkthaftpflichtgesetz eine verschuldensunabhängige
  Produkthaftung normiert, ist dem Hersteller der Einwand sorgfältiger Produktion und Kontrolle
  abgeschnitten. Es besteht demgemäß auch die Haftung, wenn ein sogenannter „Ausreißer“ vorliegt
  […].« (Modell: `Sachverhalt` hat kein Verschuldensfeld, siehe `phg_ohne_verschulden`.)
* **OGH RS0133745** (PHG §§ 1, 4, 5): Das körperliche Exemplar einer Zeitung mit einem unrichtigen Gesundheitstipp »ist kein „fehlerhaftes Produkt“«. (Der Gedanke steht hinter dem Parameter
  `produkt`.)
* **OGH RS0107605** (PHG §§ 2, 5): »Jede Ersatzpflicht setzt ein fehlerhaftes Produkt voraus. […]
  Ausschlaggebend hiefür sind die berechtigten Sicherheitserwartungen, ein objektiver Maßstab […].
  Was im Einzelfall an Produktsicherheit erwartet werden darf, ist eine Rechtsfrage […].« (Modell:
  `fehlerhaft` mit dem Parameter `erwartet`.)
* **OGH RS0117224** (PHG § 2 Z 1): »[…] soll bei Sachschäden nicht „jedermann“ in den Schutzbereich
  des Gesetzes fallen, sondern lediglich die Verbraucher (Konsumenten) […].« (Zu `sachschadenErsatz`.)
* **OGH RS0135248** (PHG § 8 Z 1): »Der Haftungsausschluss des § 8 Z 1 PHG kommt zur Anwendung, wenn
  der Fehler des Produkts auf die Befolgung zwingender Normen zurückzuführen ist, und diese für ihn
  ursächlich sind, das Produkt also „so und nicht anders“ hergestellt werden musste.«
* **OGH RS0126150** (PHG § 8 Z 2): »[…] ist auf den höchsten Stand der Wissenschaft und Technik
  abzustellen, wie er im Zeitpunkt des Inverkehrbringens des betreffenden Produkts existierte.«
* **OGH 4 Ob 199/22a** (31. 1. 2023, `JJT_20230131_OGH0002_0040OB00199_22A0000_000`): **Entschieden** ist, dass die Hemmung nach § 2 des
  1. COVID-19-JuBG auf die zehn Jahre des § 13 nicht anzuwenden ist (Randzahlen 22 bis 24). Zur Begründung sagt der OGH allgemein, die Frist sei
  absolut, »eine Hemmung oder Unterbrechung kommt mit Ausnahme der gerichtlichen Geltendmachung nicht in Betracht« (Randzahl 21). Darum fragt
  `erloschen` nicht nach einer Hemmung. Zu einem Ende an einem Samstag, Sonntag oder Feiertag sagt die Entscheidung nichts.
* **Anwendung (keine Rechtsprechung):** Die Reihenfolge der Prüfung und die Verrechnung des Selbstbehalts
  vor dem Mitverschulden sind Modellannahmen.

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
* **Zehn Jahre sind eine Höchstfrist (`klagbar_hoechstens_zehn_jahre`):** Für Produkte, die seit 1. Jänner 1994 in Verkehr gebracht wurden: Auch wenn die dreijährige
  Frist des § 1489 ABGB (über § 14 PHG) noch nicht abgelaufen wäre, erlischt der Anspruch zehn Jahre
  nach dem Inverkehrbringen, außer er wurde bis dahin gerichtlich geltend gemacht
  (`erloeschen_trotz_laufender_verjaehrung`). Die Verschuldenshaftung nach ABGB kann dann noch
  bestehen (`phg_erloschen_abgb_nicht_verjaehrt`). Eine behauptete Hemmung hilft nur gegen die Verjährung, nicht gegen das
  Erlöschen (`erloschen_auch_bei_hemmung`).
* **Ältere Produkte (`fruehere_fassung_beispiele`, `vor_1988_nie_klagbar`):** Bei Inverkehrbringen vom 1. Juli 1988 bis zum 31. Dezember 1993
  *verjährt* der Anspruch nach zehn Jahren (§ 13 in der früheren Fassung, § 19a Abs 2), er erlischt nicht: Ein freier Endtag rückt
  (RS0017550), und nach einer behaupteten Hemmung ist die Klage `offen`. Auf Produkte, die vor dem 1. Juli 1988 in Verkehr gebracht wurden, ist
  das PHG nicht anzuwenden (§§ 18, 19): kein Anspruch nach dem PHG; die Haftung nach dem ABGB bleibt.
* **Keine Vorabklausel (`klausel_aendert_nichts`):** Ein im Voraus vereinbarter Ausschluss oder
  Höchstbetrag ändert am Ersatz nichts (§ 9).
* **Äußerste Grenzen im Vergleich (`phg_laenger_als_gewaehrleistung`):** Im Verbraucherkauf beweglicher
  Neuware dauert die Gewährleistungsfrist 24 Monate (ab Übergabe), die äußerste Grenze des PHG liegt bei
  zehn Jahren (Erlöschen zehn Jahre nach dem Inverkehrbringen durch den Ersatzpflichtigen). Das sind
  verschiedene Dinge: Die zehn Jahre sind keine Frist, in der man sicher klagen kann, denn die Verjährung
  nach § 1489 ABGB (über § 14 PHG) beträgt nur drei Jahre ab Kenntnis (`klagbar`); und das PHG deckt nur
  Folgeschäden an anderen Sachen und Personen, nicht den Mangel am Produkt selbst.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Die zehn Jahre des § 13 werden in Kalendertagen gerechnet
(§ 902 Abs 2 ABGB). Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, ist nicht entschieden: bis dahin
`offen`. **Dafür** spricht § 14 PHG, der das ABGB und damit § 903 Satz 3 anwendbar macht, und Art 5 EuFrÜb; auch das Unionsrecht
lässt Fristen seiner Rechtsakte am folgenden Arbeitstag enden (Art 3 Abs 4 der Verordnung (EWG, Euratom) Nr. 1182/71). **Dagegen** spricht, dass Art 11
der Richtlinie 85/374/EWG keine Verlängerung nennt, die Richtlinie den Bereich vollständig vereinheitlicht und der OGH die Frist als absolut
bezeichnet (4 Ob 199/22a). Darin liegt der Unterschied zu § 16 Abs 8 MRG und § 25 Abs 3 GSpG, bei denen das Modell den freien Endtag
als Folgerung rücken lässt: Dort geht es nur um österreichisches Recht, hier um die Auslegung einer Richtlinie; nach
einer Entscheidung des EuGH dazu ist nicht gesucht. Für die Verjährung nach § 1489 ABGB gilt die Verschiebung (`ABGB.VerjaehrungSchadenersatz.klageRechtzeitig`), ebenso
für die Verjährung nach § 13 in der früheren Fassung. (3) Fehler, Kausalität, Inverkehrbringen und die Tatsachen des § 8
sind Parameter des Aufrufers; die Parameter `rechtsvorschrift`, `standDerWissenschaft` und
`teilprodukt` gelten nur, wenn der in Anspruch Genommene den Nachweis erbracht hat (§ 8). (4) Der
Selbstbehalt (500 Euro) wird vor dem Mitverschulden (§ 11 mit § 1304 ABGB) abgezogen; die Reihenfolge
ist im Gesetz nicht geregelt.

## Nicht modelliert

* Die Solidarhaftung (§ 10), der Rückgriff im Einzelnen (§ 12 Abs 2 und 3; modelliert ist nur Abs 1
  Satz 1), die Deckungsvorsorge (§ 16), das Übergangsrecht im Übrigen (§ 19a Abs 3), der Importeur nach § 17 und der
  Ausschluss für nukleare Ereignisse (§ 15 Abs 2).
* Was ein Fehler ist: die Wertung der Sicherheitserwartung (§ 5 Abs 1 Z 1 bis 3) ist ein Parameter;
  die Rechtsprechung dazu ist umfangreich (etwa RS0107610, RS0071549), hier nicht ausgewertet.
* Die Höhe des Schadens (Schmerzengeld, Heilungskosten, `ABGB/Schadenersatz`), Unterbrechung und
  Hemmung der Verjährung (eine Behauptung macht das Ergebnis nach Ablauf `offen`), ob die Klage gehörig fortgesetzt wurde, Ansprüche aus Gewährleistung im Einzelnen und die Haftung des Verkäufers
  aus Vertrag (§ 1298 ABGB, nur im Fall 4.12 angesprochen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 9, 11 bis 15 PHG, OGH 4 Ob 199/22a, RS0111170, RS0114120, RS0107605, RS0126150, RS0135248 | `phg_ohne_verschulden`, `haendler_haftet_gdw`, `abgb_fuellt_luecke`, `klagbar_hoechstens_zehn_jahre`

namespace AustrianLawLean.PHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung inFristVerschiebungOffen neinWirdOffen)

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

/-- Ergebnis der Prüfung. ‚Keine Haftung nach dem PHG‘ heißt nicht ‚kein Ersatz‘: andere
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

/-- Die Frist des § 13 in Jahren. -/
def erloeschensfristJahre : Nat := 10

/-- § 13: Ist der Anspruch erloschen, wenn der Ersatzpflichtige das Produkt am Tag `verkehr` in den Verkehr gebracht hat und am Tag `klage`
    geklagt wird? Bis zum Ablauf der zehn Jahre `nein`. An den Tagen, bis zu denen ein freier Endtag rücken würde, `offen` (nicht
    entschieden, siehe Kopf), danach `ja`. Für Produkte, die vor dem 1. Jänner 1994 in Verkehr gebracht wurden, `nein`: Dort verjährt der
    Anspruch (`zehnJahreVerjaehrungGewahrt`). Für Produkte nach dem 9. Dezember 2026 nach dem Ende `offen` (Richtlinie (EU) 2024/2853, siehe
    Kopf). -/
def erloschen (k : Fristkalender) (verkehr klage : Datum) : Wertung :=
  if Datum.lt verkehr ⟨1994, 1, 1⟩ then .nein
  else Wertung.nicht (neinWirdOffen
    (inFristVerschiebungOffen k (Datum.plusJahre verkehr erloeschensfristJahre) klage)
    (Datum.lt ⟨2026, 12, 9⟩ verkehr))

/-- § 13 in der früheren Fassung (`NOR12034530`): Ist die Klage vor dem Ende der Verjährungsfrist von zehn Jahren ab dem Inverkehrbringen
    erhoben? Nur für Produkte, die vor dem 1. Jänner 1994 in Verkehr gebracht wurden (§ 19a Abs 2); für spätere `ja`, weil es diese Verjährung dort
    nicht gibt. Ein freier Endtag rückt (RS0017550), nach einer behaupteten Hemmung oder Unterbrechung ist das Ergebnis `offen` statt `nein`. -/
def zehnJahreVerjaehrungGewahrt (k : Fristkalender) (verkehr klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Datum.lt verkehr ⟨1994, 1, 1⟩ then
    inFristMitHemmung k (Datum.plusJahre verkehr erloeschensfristJahre) klage hemmungBehauptet
  else .ja

/-- Der Anspruch ist am Tag `klage` klagbar, wenn er weder erloschen (§ 13) noch verjährt ist (§ 13 in der früheren Fassung; § 14 mit § 1489
    ABGB: Das PHG regelt die kurze Verjährung nicht, daher gilt das ABGB). Auf Produkte, die vor dem 1. Juli 1988 in Verkehr gebracht wurden, ist
    das PHG nicht anzuwenden (§ 19): `nein`. `hemmungBehauptet` betrifft nur die Verjährung, nicht das Erlöschen. Kenntnis und Klage liegen
    ab dem Jahr 2000 (Annahme von `ABGB.VerjaehrungSchadenersatz`). -/
def klagbar (k : Fristkalender) (verkehr : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : Datum) (hemmungBehauptet : Bool) :
    Wertung :=
  if Datum.lt verkehr ⟨1988, 7, 1⟩ then .nein
  else Wertung.und (Wertung.nicht (erloschen k verkehr klage))
    (Wertung.und (zehnJahreVerjaehrungGewahrt k verkehr klage hemmungBehauptet)
      (ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k f klage hemmungBehauptet))

/-- Befund (§ 13): Zehn Jahre sind eine Höchstfrist: Feststehend klagbar ist ein Anspruch wegen eines Produkts, das seit 1. Jänner 1994 in
    Verkehr gebracht wurde, nur, wenn die Klage spätestens zehn Jahre nach dem Inverkehrbringen erhoben wird und er nicht verjährt ist, für
    jeden Kalender. -/
theorem klagbar_hoechstens_zehn_jahre (k : Fristkalender) (verkehr klage : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (m : Bool)
    (hv : Datum.lt verkehr ⟨1994, 1, 1⟩ = false) (h : klagbar k verkehr f klage m = .ja) :
    Datum.le klage (Datum.plusJahre verkehr 10) = true ∧
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k f klage m = .ja := by
  unfold klagbar erloschen zehnJahreVerjaehrungGewahrt at h
  rw [hv] at h
  cases h88 : Datum.lt verkehr ⟨1988, 7, 1⟩ <;>
    cases hw : ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k f klage m <;>
    cases hl : Datum.le klage (Datum.plusJahre verkehr 10) <;>
    cases hi : Grundlagen.MaterielleFrist.inFrist k (Datum.plusJahre verkehr 10) klage <;>
    cases ha : Datum.lt ⟨2026, 12, 9⟩ verkehr <;>
    simp [h88, hw, hl, hi, ha, neinWirdOffen, inFristVerschiebungOffen, erloeschensfristJahre, Wertung.und, Wertung.nicht] at h ⊢

/-- Befund (§ 19): Auf ein Produkt, das vor dem 1. Juli 1988 in Verkehr gebracht wurde, ist das PHG nicht anzuwenden: kein klagbarer Anspruch nach dem
    PHG, auch bei behaupteter Hemmung. Eine Haftung nach dem ABGB schließt das nicht aus. -/
theorem vor_1988_nie_klagbar (k : Fristkalender) (verkehr klage : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (m : Bool)
    (h : Datum.lt verkehr ⟨1988, 7, 1⟩ = true) : klagbar k verkehr f klage m = .nein := by
  simp [klagbar, h]

/-- Befund (§ 13; Folgerung aus der Begründung von 4 Ob 199/22a): Ist der Anspruch erloschen, ist er nicht klagbar, auch wenn eine Hemmung behauptet ist. -/
theorem erloschen_auch_bei_hemmung (k : Fristkalender) (verkehr klage : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (m : Bool)
    (h : erloschen k verkehr klage = .ja) : klagbar k verkehr f klage m = .nein := by
  unfold klagbar
  rw [h]
  cases Datum.lt verkehr ⟨1988, 7, 1⟩ <;>
    cases Wertung.und (zehnJahreVerjaehrungGewahrt k verkehr klage m) (ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k f klage m) <;> rfl

/-- Ein Schaden, der am Tag `tag` eintritt und dessen Ursache und Schädiger der volljährige Geschädigte sofort kennt; die Handlung ist das
    Inverkehrbringen am Tag `verkehr`. -/
def schadenAm (verkehr tag : Datum) : ABGB.VerjaehrungSchadenersatz.Fall :=
  { handlung := verkehr, schadenseintritt := tag, schaden := { tatsaechlich := some tag },
    schaediger := { tatsaechlich := some tag }, ursache := { tatsaechlich := some tag },
    geburt := .volljaehrig, hindernis := .keines }

/-- Befund (§ 13, § 1489 ABGB): Auch wenn die dreijährige Verjährung noch läuft (Inverkehrbringen am 3. März 2015, Schaden und Kenntnis am
    20. Juni 2026, Klage am 1. September 2026), ist der Anspruch erloschen, auch bei behaupteter Hemmung. -/
theorem erloeschen_trotz_laufender_verjaehrung :
    let k := argKalender .offen
    let f := schadenAm ⟨2015, 3, 3⟩ ⟨2026, 6, 20⟩
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k f ⟨2026, 9, 1⟩ false = .ja ∧
    erloschen k ⟨2015, 3, 3⟩ ⟨2026, 9, 1⟩ = .ja ∧ klagbar k ⟨2015, 3, 3⟩ f ⟨2026, 9, 1⟩ false = .nein ∧
    klagbar k ⟨2015, 3, 3⟩ f ⟨2026, 9, 1⟩ true = .nein := by
  decide +kernel

/-- Befund (§ 15 Abs 1): Der Produkthaftungsanspruch ist im selben Fall erloschen, die Klage aus Verschulden nach ABGB aber nicht
    verjährt. Ob ein Verschulden vorliegt, ist damit nicht gesagt. -/
theorem phg_erloschen_abgb_nicht_verjaehrt :
    let k := argKalender .offen
    erloschen k ⟨2015, 3, 3⟩ ⟨2026, 9, 1⟩ = .ja ∧
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig k (schadenAm ⟨2015, 3, 3⟩ ⟨2026, 6, 20⟩) ⟨2026, 9, 1⟩ false = .ja := by
  decide +kernel

/-- Beispiele zum Erlöschen: Inverkehrbringen am 10. Juni 2016, Ende am Mittwoch, 10. Juni 2026: Die Klage an diesem Tag ist rechtzeitig, am
    11. ist der Anspruch erloschen. Inverkehrbringen am 4. Mai 2026, Ende am Sonntag, 4. Mai 2036: am Sonntag nicht erloschen, am
    Montag, 5. Mai, `offen`, am 6. erloschen. Inverkehrbringen am 31. Dezember 1993: am 5. Jänner 2004 nicht
    erloschen (frühere Fassung: Verjährung), Inverkehrbringen am 1. Jänner 1994: am selben Tag erloschen. -/
theorem erloschen_beispiele :
    let k := argKalender .offen
    erloschen k ⟨2016, 6, 10⟩ ⟨2026, 6, 10⟩ = .nein ∧ erloschen k ⟨2016, 6, 10⟩ ⟨2026, 6, 11⟩ = .ja ∧
    erloschen k ⟨2026, 5, 4⟩ ⟨2036, 5, 4⟩ = .nein ∧ erloschen k ⟨2026, 5, 4⟩ ⟨2036, 5, 5⟩ = .offen ∧
    erloschen k ⟨2026, 5, 4⟩ ⟨2036, 5, 6⟩ = .ja ∧
    erloschen k ⟨1993, 12, 31⟩ ⟨2004, 1, 5⟩ = .nein ∧ erloschen k ⟨1994, 1, 1⟩ ⟨2004, 1, 5⟩ = .ja := by
  decide +kernel

/-- Grenztage zur Richtlinie (EU) 2024/2853: Inverkehrbringen am 9. Dezember 2026: am 9. Dezember 2036 nicht erloschen, am 10. erloschen.
    Inverkehrbringen am 10. Dezember 2026: am 10. Dezember 2036 nicht erloschen, am 11. `offen`. -/
theorem richtlinie_2024_offen :
    let k := argKalender .offen
    erloschen k ⟨2026, 12, 9⟩ ⟨2036, 12, 9⟩ = .nein ∧ erloschen k ⟨2026, 12, 9⟩ ⟨2036, 12, 10⟩ = .ja ∧
    erloschen k ⟨2026, 12, 10⟩ ⟨2036, 12, 10⟩ = .nein ∧ erloschen k ⟨2026, 12, 10⟩ ⟨2036, 12, 11⟩ = .offen := by
  decide +kernel

/-- Beispiele zu den früheren Fassungen, Schaden und Kenntnis jeweils am 10. Juni 2003 (§ 1489 ABGB: bis 10. Juni 2006). Inverkehrbringen am
    31. Dezember 1993: Die zehn Jahre enden am Mittwoch, 31. Dezember 2003; die Klage an diesem Tag ist rechtzeitig, am 2. Jänner 2004 ist der
    Anspruch verjährt, bei behaupteter Hemmung `offen`. Inverkehrbringen am 1. Jänner 1994: Das Ende fällt auf den Neujahrstag 2004; am 2. Jänner
    `offen`, am 5. erloschen, auch bei behaupteter Hemmung. Grenze des § 19, Schaden am 3. Jänner 2000, Klage am 10., Hemmung behauptet:
    Inverkehrbringen am 30. Juni 1988: kein Anspruch nach dem PHG (`nein`), am 1. Juli 1988: `offen`, ohne Hemmung verjährt. -/
theorem fruehere_fassung_beispiele :
    let k := argKalender .offen
    let alt := schadenAm ⟨1993, 12, 31⟩ ⟨2003, 6, 10⟩
    let neu := schadenAm ⟨1994, 1, 1⟩ ⟨2003, 6, 10⟩
    klagbar k ⟨1993, 12, 31⟩ alt ⟨2003, 12, 31⟩ false = .ja ∧ klagbar k ⟨1993, 12, 31⟩ alt ⟨2004, 1, 2⟩ false = .nein ∧
    klagbar k ⟨1993, 12, 31⟩ alt ⟨2004, 1, 2⟩ true = .offen ∧
    klagbar k ⟨1994, 1, 1⟩ neu ⟨2004, 1, 2⟩ false = .offen ∧ klagbar k ⟨1994, 1, 1⟩ neu ⟨2004, 1, 5⟩ true = .nein ∧
    klagbar k ⟨1988, 6, 30⟩ (schadenAm ⟨1988, 6, 30⟩ ⟨2000, 1, 3⟩) ⟨2000, 1, 10⟩ true = .nein ∧
    klagbar k ⟨1988, 7, 1⟩ (schadenAm ⟨1988, 7, 1⟩ ⟨2000, 1, 3⟩) ⟨2000, 1, 10⟩ true = .offen ∧
    klagbar k ⟨1988, 7, 1⟩ (schadenAm ⟨1988, 7, 1⟩ ⟨2000, 1, 3⟩) ⟨2000, 1, 10⟩ false = .nein := by
  decide +kernel

/-- Beispiele zu `klagbar`: Inverkehrbringen am 4. Mai 2026, Schaden und Kenntnis am 15. Jänner 2027: Die drei Jahre enden am
    Dienstag, 15. Jänner 2030; die Klage an diesem Tag ist möglich, am 16. ist der Anspruch verjährt, bei behaupteter Hemmung `offen`. -/
theorem klagbar_beispiele :
    let k := argKalender .offen
    let f := schadenAm ⟨2026, 5, 4⟩ ⟨2027, 1, 15⟩
    klagbar k ⟨2026, 5, 4⟩ f ⟨2030, 1, 15⟩ false = .ja ∧ klagbar k ⟨2026, 5, 4⟩ f ⟨2030, 1, 16⟩ false = .nein ∧
    klagbar k ⟨2026, 5, 4⟩ f ⟨2030, 1, 16⟩ true = .offen := by
  decide +kernel

/-! ## Vergleich mit der Gewährleistung -/

/-- Befund: Im Verbraucherkauf beweglicher Neuware läuft die Gewährleistungsfrist 24 Monate
    (`FAGG.Verbraucherkauf`), die äußerste Grenze des PHG (Erlöschen) liegt erst bei zehn Jahren. Die
    beiden Zahlen sind nicht gleichartig: Das Erlöschen ist nur eine Obergrenze neben der dreijährigen
    Verjährung ab Kenntnis (`klagbar`), und die Gewährleistung betrifft den Mangel der Sache selbst, das
    PHG nur Folgeschäden an anderen Sachen und Personen (`abgb_fuellt_luecke`). -/
theorem phg_laenger_als_gewaehrleistung :
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    24 < 12 * erloeschensfristJahre := by
  decide

end AustrianLawLean.PHG.Haftung
