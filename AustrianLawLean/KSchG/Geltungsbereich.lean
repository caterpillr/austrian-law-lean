import AustrianLawLean.FAGG.Verbraucherkauf

/-!
# Verbraucherbegriff, Kostenvoranschlag, Geldschuld und Gewährleistung (§§ 1, 2, 5, 6a, 9 KSchG)

Fassung: RIS, geltende Fassung vom 4. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 1 (`NOR12041200`), § 2 (`NOR12031484`), § 5 (`NOR12031487`),
§ 6a (`NOR40148651`), § 9 (`NOR40237225`). Künftige Fassungen (Abfrage mit `--datum 2028-01-01`) gibt es
zu diesen Paragraphen nicht.

Zitate:
* **§ 1 Abs 1 KSchG:** „Dieses Hauptstück gilt für Rechtsgeschäfte, an denen 1. einerseits jemand, für den
  das Geschäft zum Betrieb seines Unternehmens gehört, (im folgenden kurz Unternehmer genannt) und 2.
  andererseits jemand, für den dies nicht zutrifft, (im folgenden kurz Verbraucher genannt) beteiligt
  sind.“
* **§ 1 Abs 2 KSchG:** „Unternehmen im Sinn des Abs. 1 Z 1 ist jede auf Dauer angelegte Organisation
  selbständiger wirtschaftlicher Tätigkeit, mag sie auch nicht auf Gewinn gerichtet sein. Juristische
  Personen des öffentlichen Rechts gelten immer als Unternehmer.“
* **§ 1 Abs 3 KSchG:** „Geschäfte, die eine natürliche Person vor Aufnahme des Betriebes ihres Unternehmens
  zur Schaffung der Voraussetzungen dafür tätigt, gehören noch nicht im Sinn des Abs. 1 Z 1 zu diesem
  Betrieb.“
* **§ 1 Abs 4 KSchG:** „Dieses Hauptstück gilt nicht für Verträge, die jemand als Arbeitnehmer oder
  arbeitnehmerähnliche Person (§ 51 Abs. 3 ASGG) mit dem Arbeitgeber schließt.“
* **§ 1 Abs 5 KSchG:** „Die Bestimmungen des I. und des II. Hauptstücks sind auch auf den Beitritt zu und
  die Mitgliedschaft bei Vereinen anzuwenden, wenn diese zwar von ihren Mitgliedern Beiträge oder
  sonstige Geldleistungen verlangen, ihnen aber nur eingeschränkte Mitgliedschaftsrechte einräumen und
  die Mitgliedschaft nicht geschäftlichen Zwecken dient.“
* **§ 2 Abs 2 KSchG:** „Soweit in Vereinbarungen von diesem Hauptstück zum Nachteil des Verbrauchers
  abgewichen wird, sind sie unwirksam.“
* **§ 5 Abs 1 KSchG:** „Für die Erstellung eines Kostenvoranschlags im Sinn des § 1170a ABGB durch den
  Unternehmer hat der Verbraucher ein Entgelt nur dann zu zahlen, wenn er vorher auf diese
  Zahlungspflicht hingewiesen worden ist.“
* **§ 5 Abs 2 KSchG:** „Wird dem Vertrag ein Kostenvoranschlag des Unternehmers zugrunde gelegt, so gilt
  dessen Richtigkeit als gewährleistet, wenn nicht das Gegenteil ausdrücklich erklärt ist.“
* **§ 6a Abs 1 KSchG:** „Sofern nicht nach der Natur des Vertragsverhältnisses – wie etwa bei Zug um Zug zu
  erfüllenden Verträgen – Barzahlung verkehrsüblich ist, hat der Unternehmer dem Verbraucher für die
  Erfüllung von dessen Geldschuld ein verkehrsübliches Bankkonto bekanntzugeben. Dies gilt nicht, wenn
  eine bestimmte andere Art der Erfüllung – etwa im Weg der Einziehung oder mittels Kreditkarte –
  vereinbart wurde.“
* **§ 6a Abs 2 KSchG:** „Wird die Geldschuld eines Verbrauchers gegenüber einem Unternehmer durch
  Banküberweisung erfüllt, so reicht es für die Rechtzeitigkeit der Erfüllung – abweichend von § 907a
  Abs. 2 erster Satz ABGB – auch bei einem im Vorhinein bestimmten Fälligkeitstermin aus, dass der
  Verbraucher am Tag der Fälligkeit den Überweisungsauftrag erteilt.“
* **§ 9 KSchG:** „Gewährleistungsrechte des Verbrauchers können vor Kenntnis des Mangels nicht
  ausgeschlossen oder eingeschränkt werden; beim Kauf von Waren sowie bei der Bereitstellung digitaler
  Leistungen ist das Verbrauchergewährleistungsgesetz zu beachten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §1" --gericht Justiz` (67 Treffer, 10 gesichtet), `"KSchG §9"` bei
`FAGG/Verbraucherkauf.lean` (dort OGH RS0065562 und RS0122042).
* **OGH RS0065309** (`ECLI:AT:OGH0002:1982:RS0065309`, Rechtssatz): „Eine bestimmte Betriebsgröße der
  Unternehmen des § 1 KSchG, ein Mindestkapital oder eine sonstige Mindestorganisation ist nicht
  erforderlich.“ Das Modell fragt deshalb nur nach dem Merkmal „auf Dauer angelegte Organisation“, nie
  nach einer Größe.
* **OGH RS0122900** (`ECLI:AT:OGH0002:2007:RS0122900`): Auch ideelle Vereine treten als Unternehmer auf,
  wenn sie wirtschaftlich relevante Tätigkeiten tatsächlich entfalten und hiefür auf Dauer organisatorisch
  eingerichtet sind. Im Modell: Merkmal `dauerhafteOrganisation` ohne Gewinnabsicht.
* **OGH RS0112893** (`ECLI:AT:OGH0002:1999:RS0112893`): Die Aufnahme eines außerordentlichen Mitglieds, dessen
  vordringlichste Pflicht die Entrichtung des Mitgliedsbeitrags ist, ist inhaltlich ein Verbrauchergeschäft.
  Das Modell bildet nur § 1 Abs 5 ab, nicht diese Auslegung.
* **OGH RS0065562** und **RS0122042** (zu § 9 KSchG, siehe `FAGG/Verbraucherkauf.lean`).

## Befunde

* **Verbraucher ist, wer nicht Unternehmer ist (`verbraucher_gdw_nicht_unternehmer`):** § 1 Abs 1 Z 2
  definiert den Verbraucher als „jemand, für den dies nicht zutrifft“. Jede Partei ist im Modell genau
  eines von beiden; ein Rechtsgeschäft zweier Unternehmer oder zweier Verbraucher ist nie ein
  Verbrauchergeschäft (`zwei_unternehmer_kein_verbrauchergeschaeft`,
  `zwei_verbraucher_kein_verbrauchergeschaeft`).
* **Juristische Personen des öffentlichen Rechts sind immer Unternehmer
  (`oeffentlich_rechtlich_immer_unternehmer`)**, auch ohne Gewinnabsicht und auch für Geschäfte außerhalb
  ihrer Aufgaben.
* **Gründungsgeschäfte machen noch nicht zum Unternehmer
  (`gruendungsgeschaeft_ist_verbrauchergeschaeft`):** Wer als natürliche Person Anschaffungen zur
  Schaffung der Voraussetzungen seines künftigen Unternehmens tätigt, bleibt dabei Verbraucher (§ 1
  Abs 3). Kauft er dagegen als bereits Gründer für den laufenden Betrieb, ist er Unternehmer.
* **Arbeitsverträge sind nie Verbrauchergeschäfte (`arbeitsvertrag_nie_verbrauchergeschaeft`)** (§ 1 Abs 4),
  gleich wie die Parteien einzustufen sind.
* **Kostenvoranschlag ohne Hinweis kostet nichts (`ohne_hinweis_kein_entgelt`)** und ein Hinweis kann das
  Entgelt nie erhöhen (`entgelt_nie_ueber_vereinbart`).
* **Bei Überweisung genügt der Auftrag am Fälligkeitstag (`ueberweisung_rechtzeitig_am_faelligkeitstag`)**;
  ein späterer Auftrag ist verspätet.
* **§ 9 und FAGG-Shop-AGB (`gewaehrleistungsausschluss_im_agb_ist_beanstandet`):** Ein Gewährleistungsausschluss
  vor Kenntnis des Mangels ist unwirksam (`ausschluss_vor_kenntnis_unwirksam`); in den Online-Shop-AGB
  des Moduls `FAGG.Verbraucherkauf` führt er folgerichtig zum Mangel `gewaehrleistungUnzulaessigBeschraenkt`.

## Nicht modelliert

* Was eine selbständige wirtschaftliche Tätigkeit ist und wann ein Geschäft „zum Betrieb gehört“
  (Mischfälle, Hilfsgeschäfte, Freiberufler, Scheinselbständigkeit): beides sind Parameter der Partei.
* Die Auslegung des Vereinsbeitritts (RS0112893 u. a.) und die Frage, wann jemand „arbeitnehmerähnlich“
  im Sinn des § 51 Abs 3 ASGG ist (Parameter `arbeitsvertrag`).
* Der Umkehrschluss aus § 9, dass Gewährleistungsrechte nach Kenntnis des Mangels beschränkt werden können,
  ist nur eine Lesart (das Gesetz sagt es nicht ausdrücklich); beim Warenkauf gilt zusätzlich § 3 VGG.
* § 2 Abs 1 (Fälle außerhalb des Verbrauchergeschäfts mit gleichen Rechtsfolgen) und die Verbandsklage
  (§§ 28 ff).
* Die 2026 neu gefassten oder eingefügten Bestimmungen: § 5a (allgemeine Informationspflichten, seit
  27. 9. 2026), § 5d (Reparaturinformationsformular), §§ 9b bis 9d (Reparaturverpflichtung des Herstellers
  und weitere, seit 1. 10. 2026), § 13a (Verbraucherverträge mit Auslandsbezug, seit 20. 11. 2026) und § 28a.
* Das Entgelt für einen Kostenvoranschlag setzt außer dem Hinweis eine Entgeltvereinbarung voraus
  (§ 1170a ABGB: im Zweifel unentgeltlich); `kostenvoranschlagEntgelt` gibt bei Hinweis das vereinbarte
  Entgelt als Obergrenze an.
* Verkehrsübliches Bankkonto (nur als Ja/Nein), Rechtzeitigkeit bei anderen Zahlungswegen, Einziehung und
  Kreditkarte (nur als Ausnahme von Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Geltungsbereich

/-! ## Unternehmer und Verbraucher (§ 1 KSchG) -/

/-- Eine Vertragspartei mit den Merkmalen, die § 1 Abs 1 bis 3 KSchG abfragt. -/
structure Partei where
  /-- § 1 Abs 2 Satz 1: Die Partei betreibt ein Unternehmen, also eine auf Dauer angelegte Organisation
      selbständiger wirtschaftlicher Tätigkeit (auch ohne Gewinnabsicht). -/
  dauerhafteOrganisation : Bool := false
  /-- § 1 Abs 1 Z 1: Das Geschäft gehört zum Betrieb dieses Unternehmens. -/
  geschaeftGehoertZumBetrieb : Bool := false
  /-- § 1 Abs 2 Satz 2: Juristische Person des öffentlichen Rechts. -/
  oeffentlichRechtlich : Bool := false
  /-- § 1 Abs 3: Natürliche Person, die das Geschäft vor Aufnahme des Betriebes tätigt, um die
      Voraussetzungen dafür zu schaffen. -/
  gruendungsgeschaeft : Bool := false
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1, Abs 2 und 3: Unternehmer ist, für wen das Geschäft zum Betrieb seines Unternehmens
    gehört; juristische Personen des öffentlichen Rechts gelten immer als Unternehmer; ein
    Gründungsgeschäft gehört noch nicht zum Betrieb. -/
def istUnternehmer (p : Partei) : Bool :=
  p.oeffentlichRechtlich ||
    (p.dauerhafteOrganisation && p.geschaeftGehoertZumBetrieb && !p.gruendungsgeschaeft)

/-- § 1 Abs 1 Z 2: Verbraucher ist, „für den dies nicht zutrifft“. -/
def istVerbraucher (p : Partei) : Bool := !istUnternehmer p

/-- § 1 Abs 1, 4: Das I. Hauptstück gilt für ein Rechtsgeschäft zwischen einem Unternehmer und einem
    Verbraucher, nicht für Verträge eines Arbeitnehmers oder Arbeitnehmerähnlichen mit dem Arbeitgeber
    (`arbeitsvertrag`). Die Reihenfolge der beiden Parteien spielt keine Rolle. -/
def verbrauchergeschaeft (a b : Partei) (arbeitsvertrag : Bool) : Bool :=
  !arbeitsvertrag && ((istUnternehmer a && istVerbraucher b) || (istUnternehmer b && istVerbraucher a))

/-- § 1 Abs 5: Beitritt zu einem Verein, der Beiträge oder Geldleistungen verlangt, aber nur
    eingeschränkte Mitgliedschaftsrechte einräumt, wenn die Mitgliedschaft nicht geschäftlichen Zwecken
    dient: Das I. und II. Hauptstück gelten. -/
def vereinsbeitrittErfasst (verlangtGeldleistungen eingeschraenkteRechte geschaeftlicherZweck : Bool) :
    Bool :=
  verlangtGeldleistungen && eingeschraenkteRechte && !geschaeftlicherZweck

/-! ## Kostenvoranschlag (§ 5 KSchG) -/

/-- § 5 Abs 1: Das Entgelt für die Erstellung eines Kostenvoranschlags (in Cent) schuldet der
    Verbraucher nur, wenn er vorher auf die Zahlungspflicht hingewiesen wurde. Mit Hinweis ist
    `vereinbartCent` die Obergrenze (die Vereinbarung selbst ist Voraussetzung, § 1170a ABGB). -/
def kostenvoranschlagEntgelt (vorherHingewiesen : Bool) (vereinbartCent : Nat) : Nat :=
  if vorherHingewiesen then vereinbartCent else 0

/-- § 5 Abs 2: Wird dem Vertrag ein Kostenvoranschlag zugrunde gelegt, gilt seine Richtigkeit als
    gewährleistet, außer das Gegenteil ist ausdrücklich erklärt. -/
def richtigkeitGewaehrleistet (zugrundeGelegt gegenteilAusdruecklichErklaert : Bool) : Bool :=
  zugrundeGelegt && !gegenteilAusdruecklichErklaert

/-! ## Erfüllung einer Geldschuld (§ 6a KSchG) -/

/-- § 6a Abs 1: Der Unternehmer muss ein verkehrsübliches Bankkonto bekanntgeben, außer Barzahlung ist
    verkehrsüblich oder eine andere Art der Erfüllung (Einziehung, Kreditkarte) wurde vereinbart. -/
def bankkontoBekanntzugeben (barzahlungVerkehrsueblich andereErfuellungsartVereinbart : Bool) : Bool :=
  !barzahlungVerkehrsueblich && !andereErfuellungsartVereinbart

/-- § 6a Abs 2: Bei Banküberweisung des Verbrauchers ist rechtzeitig erfüllt, wenn der
    Überweisungsauftrag spätestens am Tag der Fälligkeit erteilt wird (Tage als Zahlen). -/
def ueberweisungRechtzeitig (faelligkeitstag auftragstag : Nat) : Bool :=
  decide (auftragstag ≤ faelligkeitstag)

/-! ## Gewährleistung (§ 9 KSchG) -/

/-- § 9 Satz 1: Eine Vereinbarung, die Gewährleistungsrechte des Verbrauchers ausschließt oder
    einschränkt, ist unwirksam, wenn sie vor Kenntnis des Mangels getroffen wird. Ergebnis `true` heißt
    unwirksam; `false` heißt nur: § 9 greift nicht (nicht „zulässig“, sonst gelten VGG, § 879 ABGB). -/
def ausschlussUnwirksam (verbrauchergeschaeft vorKenntnisDesMangels : Bool) : Bool :=
  verbrauchergeschaeft && vorKenntnisDesMangels

/-! ## Sätze -/

/-- Jede Partei ist Unternehmer oder Verbraucher, nie beides (§ 1 Abs 1 Z 1 und Z 2). -/
theorem verbraucher_gdw_nicht_unternehmer (p : Partei) :
    istVerbraucher p = true ↔ istUnternehmer p = false := by
  unfold istVerbraucher; cases istUnternehmer p <;> simp

/-- Zwei Unternehmer schließen nie ein Verbrauchergeschäft. -/
theorem zwei_unternehmer_kein_verbrauchergeschaeft (a b : Partei) (ar : Bool)
    (ha : istUnternehmer a = true) (hb : istUnternehmer b = true) :
    verbrauchergeschaeft a b ar = false := by
  simp [verbrauchergeschaeft, istVerbraucher, ha, hb]

/-- Zwei Verbraucher schließen nie ein Verbrauchergeschäft. -/
theorem zwei_verbraucher_kein_verbrauchergeschaeft (a b : Partei) (ar : Bool)
    (ha : istVerbraucher a = true) (hb : istVerbraucher b = true) :
    verbrauchergeschaeft a b ar = false := by
  simp [istVerbraucher] at ha hb
  simp [verbrauchergeschaeft, istVerbraucher, ha, hb]

/-- § 1 Abs 2 Satz 2: Juristische Personen des öffentlichen Rechts sind immer Unternehmer. -/
theorem oeffentlich_rechtlich_immer_unternehmer (p : Partei) (h : p.oeffentlichRechtlich = true) :
    istUnternehmer p = true := by
  simp [istUnternehmer, h]

/-- § 1 Abs 3: Ein Gründungsgeschäft einer Partei ohne öffentlich-rechtliche Stellung macht sie nicht zum
    Unternehmer, wie das Unternehmen sonst auch aussehen mag. -/
theorem gruendungsgeschaeft_ist_verbrauchergeschaeft (p : Partei) (h : p.gruendungsgeschaeft = true)
    (ho : p.oeffentlichRechtlich = false) : istVerbraucher p = true := by
  simp [istVerbraucher, istUnternehmer, h, ho]

/-- § 1 Abs 4: Ein Arbeitsvertrag ist nie ein Verbrauchergeschäft. -/
theorem arbeitsvertrag_nie_verbrauchergeschaeft (a b : Partei) :
    verbrauchergeschaeft a b true = false := by
  simp [verbrauchergeschaeft]

/-- § 5 Abs 1: Ohne vorherigen Hinweis schuldet der Verbraucher für den Kostenvoranschlag nichts. -/
theorem ohne_hinweis_kein_entgelt (e : Nat) : kostenvoranschlagEntgelt false e = 0 := rfl

/-- § 5 Abs 1: Der Hinweis kann das Entgelt nur freigeben, nie über das Vereinbarte erhöhen. -/
theorem entgelt_nie_ueber_vereinbart (h : Bool) (e : Nat) : kostenvoranschlagEntgelt h e ≤ e := by
  cases h <;> simp [kostenvoranschlagEntgelt]

/-- § 6a Abs 2: Am Fälligkeitstag erteilter Überweisungsauftrag ist rechtzeitig. -/
theorem ueberweisung_rechtzeitig_am_faelligkeitstag (f : Nat) : ueberweisungRechtzeitig f f = true := by
  simp [ueberweisungRechtzeitig]

/-- § 9: Ein Ausschluss vor Kenntnis des Mangels ist im Verbrauchergeschäft unwirksam. -/
theorem ausschluss_vor_kenntnis_unwirksam : ausschlussUnwirksam true true = true := rfl

/-- Anschluss an `FAGG.Verbraucherkauf`: Verbraucherseitig unwirksame Gewährleistungsausschlüsse sind in
    den Online-Shop-AGB als Mangel erfasst und machen sie unzulässig. -/
theorem gewaehrleistungsausschluss_im_agb_ist_beanstandet (a : FAGG.Verbraucherkauf.OnlineShopAGB)
    (h : a.gewaehrleistungVerkuerztOderAusgeschlossen = true) :
    ausschlussUnwirksam true true = true ∧
    FAGG.Verbraucherkauf.AgbMangel.gewaehrleistungUnzulaessigBeschraenkt ∈
      FAGG.Verbraucherkauf.pruefeAGB a ∧
    FAGG.Verbraucherkauf.zulaessig a = false :=
  ⟨rfl, (FAGG.Verbraucherkauf.gewaehrleistungsausschluss_nie_zulaessig a h).1,
    (FAGG.Verbraucherkauf.gewaehrleistungsausschluss_nie_zulaessig a h).2⟩

/-! ## Nicht-Leerheit: Beispiele -/

/-- Anna, angestellte Lehrerin: privat unterwegs. -/
def privatperson : Partei := {}

/-- Ein Küchenstudio: Unternehmen, Geschäft gehört zum Betrieb. -/
def kuechenstudio : Partei := { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }

/-- Eine Gemeinde: juristische Person des öffentlichen Rechts. -/
def gemeinde : Partei := { oeffentlichRechtlich := true }

/-- Eine Gründerin kauft vor Betriebsaufnahme die Einrichtung. -/
def gruenderin : Partei :=
  { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true, gruendungsgeschaeft := true }

example : verbrauchergeschaeft kuechenstudio privatperson false = true := by decide
example : verbrauchergeschaeft privatperson kuechenstudio false = true := by decide
example : verbrauchergeschaeft kuechenstudio privatperson true = false := by decide
example : verbrauchergeschaeft kuechenstudio kuechenstudio false = false := by decide
example : verbrauchergeschaeft gemeinde privatperson false = true := by decide
example : verbrauchergeschaeft gruenderin kuechenstudio false = true := by decide
example : istUnternehmer gruenderin = false := by decide
example : istUnternehmer { gruenderin with gruendungsgeschaeft := false } = true := by decide
example : vereinsbeitrittErfasst true true false = true := by decide
example : vereinsbeitrittErfasst true true true = false := by decide
example : kostenvoranschlagEntgelt true 9000 = 9000 := by decide
example : kostenvoranschlagEntgelt false 9000 = 0 := by decide
example : richtigkeitGewaehrleistet true false = true := by decide
example : richtigkeitGewaehrleistet true true = false := by decide
example : bankkontoBekanntzugeben false false = true := by decide
example : bankkontoBekanntzugeben true false = false := by decide
example : bankkontoBekanntzugeben false true = false := by decide
example : ueberweisungRechtzeitig 30 30 = true := by decide
example : ueberweisungRechtzeitig 30 31 = false := by decide
example : ausschlussUnwirksam true true = true := by decide
example : ausschlussUnwirksam true false = false := by decide

end AustrianLawLean.KSchG.Geltungsbereich
