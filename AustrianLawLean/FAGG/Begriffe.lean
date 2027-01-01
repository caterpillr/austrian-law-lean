/-!
# FAGG: Zwingendes Recht und Begriffe (§§ 2 und 3)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`): § 2 (`NOR40162328`), § 3 (`NOR40279250`).

Zitate:
* **§ 2 FAGG:** „Soweit Vereinbarungen zum Nachteil des Verbrauchers von den Bestimmungen dieses Bundesgesetzes abweichen, sind sie unwirksam.“
* **§ 3 Z 2 FAGG:** „„Fernabsatzvertrag“ jeden Vertrag, der zwischen einem Unternehmer und einem Verbraucher ohne gleichzeitige körperliche Anwesenheit des Unternehmers und des Verbrauchers im Rahmen eines für den Fernabsatz organisierten Vertriebs- oder Dienstleistungssystems geschlossen wird, wobei bis einschließlich des Zustandekommens des Vertrags ausschließlich Fernkommunikationsmittel verwendet werden;“
* **§ 3 Z 3 FAGG:** „„Geschäftsräume“ unbewegliche Gewerberäume, in denen der Unternehmer seine Tätigkeit dauerhaft ausübt, oder bewegliche Gewerberäume, in denen der Unternehmer seine Tätigkeit für gewöhnlich ausübt;“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen am 1. Jänner 2027 (RIS Justiz, Rechtssätze zu § 10): RS0131794 hält Papier für einen dauerhaften Datenträger; der Rechtssatz zählt die Begriffe noch nach der alten Nummerierung (damals Z 5, heute Z 9). Er wird nicht
gerechnet: Ob ein Medium die Voraussetzungen erfüllt, sind Eingaben (`dauerhafterDatentraeger`).

## Annahmen

* Die Begriffe sind abschließende Begriffsbestimmungen („jeden“, „bezeichnet der Ausdruck“); fehlt ein Merkmal, ist der Begriff nicht erfüllt. Ob ein Merkmal vorliegt, ist Eingabe.
* Bei § 3 Z 1 lit c ist das ‚persönliche und individuelle Ansprechen‘ samt dem unmittelbar folgenden Vertragsschluss eine Eingabe.

## Nicht modelliert

Die Eigenschaftsbegriffe Kompatibilität, Funktionalität, Interoperabilität und Haltbarkeit (Z 12 bis 14, 17) sowie die personenbezogenen Daten (Z 7, Verweis auf die DSGVO) und der Reparierbarkeitswert (Z 19) sind reine Begriffsbestimmungen ohne eigene Rechtsfolge in diesem Modell; sie kommen in `FAGG.Information` als Eingaben vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 und 3 FAGG: zwingendes Recht, Fernabsatz, Auswärtsgeschäft, Geschäftsraum, akzessorischer Vertrag, dauerhafter Datenträger | `fagg_fernabsatz_gdw`, `fagg_auswaerts_je_fall`, `fagg_nachteil_unwirksam`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Begriffe

/-- § 2: Ist eine Vereinbarung wirksam? Weicht sie zum Nachteil des Verbrauchers ab, ist sie unwirksam; sonst sagt § 2 nichts (`none`). Verbraucher ist Voraussetzung.
    @key 20008847/p2/t1 -/
def vereinbarungWirksam (abweichungZumNachteil : Bool) : Option Bool :=
  if abweichungZumNachteil then some false else none

/-- Die vier Wege des § 3 Z 1 zu einem Auswärtsgeschäft. -/
structure Abschluss where
  /-- Zwischen einem Unternehmer und einem Verbraucher. -/
  unternehmerVerbraucher : Bool
  /-- lit a: beide gleichzeitig körperlich anwesend an einem Ort, der kein Geschäftsraum ist, dort geschlossen. -/
  dortGeschlossen : Bool
  /-- lit b: der Verbraucher hat unter den Umständen der lit a ein Angebot gemacht. -/
  dortAngebot : Bool
  /-- lit c: in den Geschäftsräumen oder per Fernkommunikation, unmittelbar nach persönlichem, individuellem Ansprechen außerhalb bei gleichzeitiger Anwesenheit. -/
  nachAnsprechen : Bool
  /-- lit d: auf einem Ausflug, vom Unternehmer oder Beauftragten zur Werbung und zum Abschluss organisiert (Absicht oder Ergebnis). -/
  aufWerbeausflug : Bool
  deriving DecidableEq, Repr

/-- § 3 Z 1: außerhalb von Geschäftsräumen geschlossener Vertrag.
    * @key 20008847/p3/t1/satz1
    * @key 20008847/p3/z1/satz1
    * @key 20008847/p3/z1/lita
    * @key 20008847/p3/z1/litb
    * @key 20008847/p3/z1/litc
    * @key 20008847/p3/z1/litd -/
def auswaertsvertrag (a : Abschluss) : Bool :=
  a.unternehmerVerbraucher && (a.dortGeschlossen || a.dortAngebot || a.nachAnsprechen || a.aufWerbeausflug)

/-- § 3 Z 2: Fernabsatzvertrag: ohne gleichzeitige Anwesenheit, in einem für den Fernabsatz organisierten System, bis zum Zustandekommen nur Fernkommunikationsmittel.
    @key 20008847/p3/z2 -/
def fernabsatzvertrag (unternehmerVerbraucher gleichzeitigAnwesend organisiertesSystem nurFernkommunikation : Bool) : Bool :=
  unternehmerVerbraucher && !gleichzeitigAnwesend && organisiertesSystem && nurFernkommunikation

/-- § 3 Z 3: Geschäftsraum: unbeweglich und dauerhaft genutzt, oder beweglich und für gewöhnlich genutzt.
    @key 20008847/p3/z3 -/
def geschaeftsraum (gewerberaum beweglich dauerhaft fuerGewoehnlich : Bool) : Bool :=
  gewerberaum && (if beweglich then fuerGewoehnlich else dauerhaft)

/-- § 3 Z 3a: Finanzdienstleistung: Bankdienstleistung oder Dienstleistung im Zusammenhang mit Kredit, Versicherung, Altersversorgung von Einzelpersonen, Geldanlage oder Zahlung. -/
inductive Finanzsparte where
  | bank
  | kredit
  | versicherung
  | altersversorgung
  | geldanlage
  | zahlung
  | andere
  deriving DecidableEq, Repr

/-- @key 20008847/p3/z3a -/
def finanzdienstleistung : Finanzsparte → Bool
  | .andere => false
  | _ => true

/-- § 3 Z 4 bis 6: digitale Leistung: digitaler Inhalt oder digitale Dienstleistung. Eine digitale Dienstleistung ermöglicht Erstellen, Verarbeiten, Speichern oder Zugang zu digitalen Daten (lit a) oder
    gemeinsames Nutzen und Interaktion mit hochgeladenen Daten (lit b), auch wenn sie nach Anweisung des Verbrauchers entwickelt wird (Schlussteil).
    * @key 20008847/p3/z4
    * @key 20008847/p3/z5
    * @key 20008847/p3/z6/satz1
    * @key 20008847/p3/z6/lita
    * @key 20008847/p3/z6/litb
    * @key 20008847/p3/z6/s1 -/
def digitaleLeistung (digitaleDatenAlsInhalt datenVerarbeitenOderZugang gemeinsameNutzung : Bool) : Bool :=
  digitaleDatenAlsInhalt || datenVerarbeitenOderZugang || gemeinsameNutzung

/-- § 3 Z 8: öffentliche Versteigerung: Bieter persönlich anwesend oder mit der Möglichkeit dazu, transparentes Bietverfahren des Versteigerers, Zuschlag verpflichtet.
    @key 20008847/p3/z8 -/
def oeffentlicheVersteigerung (anwesenheitMoeglich transparentesBietverfahrenDesVersteigerers zuschlagVerpflichtet : Bool) : Bool :=
  anwesenheitMoeglich && transparentesBietverfahrenDesVersteigerers && zuschlagVerpflichtet

/-- § 3 Z 9: dauerhafter Datenträger: persönlich gerichtete Informationen speichern, angemessen lange einsehen, unverändert wiedergeben.
    @key 20008847/p3/z9 -/
def dauerhafterDatentraeger (speichert lang einsehbar unveraendert : Bool) : Bool :=
  speichert && lang && einsehbar && unveraendert

/-- § 3 Z 10, 11: Online-Marktplatz: Software (auch Website oder App), die der Unternehmer oder jemand in seinem Namen betreibt und die Fernabsatzverträge mit anderen Unternehmern oder Verbrauchern ermöglicht.
    Wer ihn Verbrauchern zur Verfügung stellt, ist Anbieter.
    * @key 20008847/p3/z10
    * @key 20008847/p3/z11 -/
def onlineMarktplatz (softwareDesUnternehmers ermoeglichtVertraegeMitAnderen : Bool) : Bool :=
  softwareDesUnternehmers && ermoeglichtVertraegeMitAnderen

/-- § 3 Z 15: akzessorischer Vertrag: Waren oder Dienstleistungen im Zusammenhang mit einem Fern- oder Auswärtsgeschäft, geliefert vom Unternehmer oder von einem Dritten auf Grund einer Vereinbarung mit ihm.
    @key 20008847/p3/z15 -/
def akzessorisch (zusammenhang vomUnternehmer vomDrittenMitVereinbarung : Bool) : Bool :=
  zusammenhang && (vomUnternehmer || vomDrittenMitVereinbarung)

/-- § 3 Z 16: gewerbliche Haltbarkeitsgarantie: vertragliche Garantie des Herstellers über die Haltbarkeit für einen Zeitraum mit unmittelbarem Anspruch auf Verbesserung oder Austausch.
    @key 20008847/p3/z16 -/
def haltbarkeitsgarantie (vomHersteller ueberHaltbarkeit befristet unmittelbarerAnspruch : Bool) : Bool :=
  vomHersteller && ueberHaltbarkeit && befristet && unmittelbarerAnspruch

/-- § 3 Z 18: Hersteller: wer die Ware herstellt, in die Union einführt oder sich durch Name, Marke oder Kennzeichen als Hersteller bezeichnet.
    @key 20008847/p3/z18 -/
def hersteller (stelltHer fuehrtInUnionEin eigenesKennzeichen : Bool) : Bool :=
  stelltHer || fuehrtInUnionEin || eigenesKennzeichen

/-- § 3 Z 20: Softwareaktualisierung: kostenfrei und notwendig, damit Ware oder digitale Leistung weiter dem Vertrag entspricht.
    @key 20008847/p3/z20 -/
def softwareaktualisierung (kostenfrei fuerVertragsmaessigkeitNoetig : Bool) : Bool :=
  kostenfrei && fuerVertragsmaessigkeitNoetig

/-! @nicht-modelliert 20008847/p3/z7: Verweis auf den Begriff der DSGVO; keine eigene Rechtsfolge in diesem Gesetz.
    @nicht-modelliert 20008847/p3/z12: Eigenschaftsbegriff, dessen Vorliegen Tatsachenfrage ist.
    @nicht-modelliert 20008847/p3/z13: Eigenschaftsbegriff, dessen Vorliegen Tatsachenfrage ist.
    @nicht-modelliert 20008847/p3/z14: Eigenschaftsbegriff, dessen Vorliegen Tatsachenfrage ist.
    @nicht-modelliert 20008847/p3/z17: Eigenschaftsbegriff, dessen Vorliegen Tatsachenfrage ist.
    @nicht-modelliert 20008847/p3/z19: Wert nach Unionsanforderungen; das Gesetz verweist nur darauf. -/

/-- § 2: Eine nachteilige Abweichung ist unwirksam, sonst sagt § 2 nichts. -/
theorem fagg_nachteil_unwirksam : vereinbarungWirksam true = some false ∧ vereinbarungWirksam false = none := by decide

/-- § 3 Z 2: Fernabsatz verlangt alle vier Merkmale. -/
theorem fagg_fernabsatz_gdw (u g s n : Bool) :
    fernabsatzvertrag u g s n = true ↔ u = true ∧ g = false ∧ s = true ∧ n = true := by
  unfold fernabsatzvertrag
  cases u <;> cases g <;> cases s <;> cases n <;> simp

/-- § 3 Z 1: Jeder der vier Wege genügt, ohne Unternehmer und Verbraucher keiner. -/
theorem fagg_auswaerts_je_fall :
    auswaertsvertrag ⟨true, true, false, false, false⟩ = true ∧ auswaertsvertrag ⟨true, false, true, false, false⟩ = true ∧
    auswaertsvertrag ⟨true, false, false, true, false⟩ = true ∧ auswaertsvertrag ⟨true, false, false, false, true⟩ = true ∧
    auswaertsvertrag ⟨true, false, false, false, false⟩ = false ∧ auswaertsvertrag ⟨false, true, true, true, true⟩ = false := by
  decide

/-- Geschäftsraum, Finanzdienstleistung, digitale Leistung und die übrigen Begriffe: je erfüllt und nicht erfüllt. -/
theorem fagg_begriffe_beispiele :
    geschaeftsraum true false true false = true ∧ geschaeftsraum true false false true = false ∧
    geschaeftsraum true true false true = true ∧ geschaeftsraum true true true false = false ∧ geschaeftsraum false false true true = false ∧
    finanzdienstleistung .altersversorgung = true ∧ finanzdienstleistung .zahlung = true ∧ finanzdienstleistung .andere = false ∧
    digitaleLeistung true false false = true ∧ digitaleLeistung false true false = true ∧ digitaleLeistung false false true = true ∧ digitaleLeistung false false false = false ∧
    oeffentlicheVersteigerung true true true = true ∧ oeffentlicheVersteigerung false true true = false ∧ oeffentlicheVersteigerung true false true = false ∧ oeffentlicheVersteigerung true true false = false ∧
    dauerhafterDatentraeger true true true true = true ∧ dauerhafterDatentraeger false true true true = false ∧ dauerhafterDatentraeger true false true true = false ∧
    dauerhafterDatentraeger true true false true = false ∧ dauerhafterDatentraeger true true true false = false ∧
    onlineMarktplatz true true = true ∧ onlineMarktplatz true false = false ∧ onlineMarktplatz false true = false ∧
    akzessorisch true true false = true ∧ akzessorisch true false true = true ∧ akzessorisch true false false = false ∧ akzessorisch false true true = false ∧
    haltbarkeitsgarantie true true true true = true ∧ haltbarkeitsgarantie false true true true = false ∧ haltbarkeitsgarantie true false true true = false ∧
    haltbarkeitsgarantie true true false true = false ∧ haltbarkeitsgarantie true true true false = false ∧
    hersteller true false false = true ∧ hersteller false true false = true ∧ hersteller false false true = true ∧ hersteller false false false = false ∧
    softwareaktualisierung true true = true ∧ softwareaktualisierung false true = false ∧ softwareaktualisierung true false = false := by
  decide

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): alle 64 Mutanten getötet. -/

end AustrianLawLean.FAGG.Begriffe
