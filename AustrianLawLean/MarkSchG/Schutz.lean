import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Marke: Eintragung, Schutzdauer, Löschung, Verwirkung (§§ 1, 2, 4, 19, 33a, 34, 58 MSchG 1970)

Das Markenschutzgesetz 1970 (Gesetzesnummer 10002180) heißt im RIS und in der Rechtsprechung „MSchG“.
Das Verzeichnis `MSchG/` gehört schon dem Mutterschutzgesetz, deshalb liegt dieses Modul unter
`MarkSchG/`.

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): geltende Fassung am 4. Dezember 2026. § 1 (`NOR40209561`), § 2 (`NOR40209562`), § 4
(`NOR40209563`), § 19 (`NOR40194825`), § 33a (`NOR40209579`), § 34 (`NOR40209582`), § 58
(`NOR40209586`).

Zitate:
* **§ 1 MSchG:** „Marken können Zeichen aller Art sein, insbesondere Wörter, einschließlich
  Personennamen, oder Abbildungen, Buchstaben, Zahlen, Farben, die Form oder Verpackung der Ware oder
  Klänge, soweit solche Zeichen geeignet sind, 1) Waren oder Dienstleistungen eines Unternehmens von
  denjenigen anderer Unternehmen zu unterscheiden und 2) im Markenregister in einer Weise dargestellt
  zu werden, dass die zuständigen Behörden und das Publikum den Gegenstand des ihrem Inhaber gewährten
  Schutzes klar und eindeutig bestimmen können.“
* **§ 2 Abs 1 MSchG:** „Der Erwerb des Markenrechtes erfordert die Eintragung der Marke in das
  Markenregister.“
* **§ 4 Abs 1 MSchG (Auszug):** „Von der Registrierung ausgeschlossen sind Zeichen, die […] 2. nicht als
  Marke gemäß § 1 eintragungsfähig sind; 3. keine Unterscheidungskraft haben; 4. ausschließlich aus
  Zeichen oder Angaben bestehen, welche im Verkehr zur Bezeichnung der Art, der Beschaffenheit, der
  Menge, der Bestimmung, des Wertes, der geographischen Herkunft oder der Zeit der Herstellung der Ware
  oder der Erbringung der Dienstleistung oder zur Bezeichnung sonstiger Merkmale der Ware oder
  Dienstleistung dienen können; 5. ausschließlich aus Zeichen oder Angaben bestehen, die im allgemeinen
  Sprachgebrauch oder in den redlichen und ständigen Verkehrsgepflogenheiten zur Bezeichnung der Ware
  oder Dienstleistung üblich sind; […] 7. gegen die öffentliche Ordnung oder gegen die guten Sitten
  verstoßen; 8. geeignet sind, das Publikum zum Beispiel über die Art, die Beschaffenheit oder die
  geographische Herkunft der Ware oder Dienstleistung zu täuschen; […]“
* **§ 4 Abs 2 MSchG:** „Die Registrierung wird jedoch in den Fällen des Abs. 1 Z 3, 4 und 5 zugelassen,
  wenn das Zeichen innerhalb der beteiligten Verkehrskreise vor der Anmeldung infolge seiner Benutzung
  Unterscheidungskraft im Inland erworben hat.“
* **§ 19 Abs 1 MSchG:** „Das Markenrecht entsteht mit dem Tag der Eintragung in das Markenregister
  (Registrierung). Die Schutzdauer beträgt zehn Jahre ab dem Tag der Anmeldung. Sie kann durch
  rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre verlängert werden. Die neue
  Schutzdauer ist ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen
  Schutzdauer an zu berechnen.“
* **§ 33a Abs 1 MSchG:** „Jedermann kann die Löschung einer im Inland registrierten oder gemäß § 2 Abs. 2
  in Österreich Schutz genießenden Marke beantragen, soweit diese für die Waren oder Dienstleistungen,
  für die sie eingetragen ist, innerhalb der letzten fünf Jahre vor dem Tag der Antragstellung im Inland
  weder vom Markeninhaber noch mit dessen Zustimmung von einem Dritten ernsthaft kennzeichenmäßig im
  Sinne des § 10a benutzt wurde, es sei denn, dass der Markeninhaber die Nichtbenutzung rechtfertigen
  kann.“
* **§ 33a Abs 3 und 5 MSchG:** „Eine erstmalige oder wiederaufgenommene Benutzung nach einem
  ununterbrochenen Zeitraum der Nichtbenutzung von fünf Jahren, die innerhalb von drei Monaten vor
  einem Löschungsantrag gemäß Abs. 1 erfolgt ist, bleibt unberücksichtigt, wenn die Vorbereitungen für
  diese Benutzung erst stattgefunden haben, nachdem der Markeninhaber Kenntnis davon erlangt hat, dass
  der Löschungsantrag gestellt werden könnte.“ „Die Benutzung ist vom Markeninhaber nachzuweisen.“
* **§ 34 MSchG:** „Jedermann kann die Löschung einer Marke begehren, wenn der Anmelder bei der Anmeldung
  bösgläubig war.“
* **§ 58 Abs 1 Satz 1 MSchG:** „Hat der Inhaber einer älteren Marke die Benutzung eine jüngeren
  registrierten Marke im Inland während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in
  Kenntnis dieser Benutzung geduldet, so kann er sich hinsichtlich der Waren oder Dienstleistungen, für
  die diese jüngere Marke benutzt worden ist, nicht aufgrund seines älteren Rechts der Benutzung
  widersetzen, es sei denn, die Anmeldung der jüngeren Marke wurde bösgläubig vorgenommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §33a" --gericht Justiz` (27 Treffer, 10 gezeigt). Nur was im Wortlaut
steht:
* **RS0123518 (OGH):** »Der Beklagte muss im Verletzungsprozess nach Ablauf der Benutzungsschonfrist das
  Erlöschen der Marke wegen nicht ernsthafter Benutzung nur behaupten; dem Kläger (Markeninhaber)
  obliegt dann die Behauptung und der Beweis, dass er oder mit seiner Zustimmung ein Dritter die Marke
  ernsthaft benutzt habe. Bei Fehlen entsprechender Behauptungen oder einem non liquet auf der
  Sachverhaltsebene ist vom Vorliegen des Löschungstatbestands und damit auch vom Erlöschen des
  Unterlassungsanspruchs auszugehen.« Im Modell: Beweislast des Markeninhabers, `benutzung_unbewiesen`.

## Befunde

* **Verkehrsdurchsetzung heilt nur drei Gründe (`verkehrsgeltung_heilt_nur_z3_z4_z5`):** Ein Zeichen, das
  gegen die guten Sitten verstößt oder täuscht (§ 4 Abs 1 Z 7, 8), wird auch durch noch so große
  Verkehrsgeltung nicht eintragbar; fehlende Unterscheidungskraft, beschreibende und übliche Zeichen
  (Z 3, 4, 5) schon (§ 4 Abs 2).
* **Spät eingetragen heißt kürzer geschützt (`spaetere_eintragung_kuerzerer_schutz`):** Die Schutzdauer
  läuft ab der Anmeldung, das Markenrecht entsteht aber erst mit der Eintragung (§ 19 Abs 1): Jeder
  Monat Verzögerung bei der Eintragung kürzt die verbleibende Schutzdauer der ersten Schutzdauer um
  einen Monat, solange noch Schutz übrig ist (`spaetere_eintragung_ein_monat_weniger`); nach Ablauf der
  ersten Schutzdauer ist der Rest null (`spaetere_eintragung_kuerzerer_schutz` sagt nur, dass er nie
  länger wird).
* **Verlängerung ohne Lücke (`erneuerung_schliesst_an`):** Die neue Schutzdauer schließt an das Ende der
  vorangegangenen an, egal wann die Erneuerungsgebühr gezahlt wird; die Endzeitpunkte hängen nur an der
  Zahl der Verlängerungen.
* **Mehr Benutzung, nie leichter löschbar (`zusaetzliche_benutzung_nie_schlechter`):** Eine zusätzliche
  Benutzung macht die Löschung wegen Nichtbenutzung nie wahrscheinlicher; Beispiele für beide Ausgänge
  in `benutzung_verhindert_loeschung` (ohne Benutzung löschbar, mit Benutzung im letzten Jahr nicht).
* **Fünf Jahre Duldung (`verwirkung_fuenf_jahre`):** Wer die Benutzung einer jüngeren Marke fünf Jahre in
  Kenntnis duldet, kann sich ihr nicht mehr widersetzen, außer die Anmeldung war bösgläubig.

**Annahmen:** (1) Zeiten sind ganze Monate seit einem Bezugspunkt, „fünf Jahre“ heißt 60 Monate und
„innerhalb der letzten fünf Jahre vor dem Tag der Antragstellung“ heißt: Benutzung im Monat `m`, wenn
`antrag ≤ m + 60` und `m ≤ antrag`; der Tag der Antragstellung selbst und die tagesgenaue Frist sind nicht
modelliert. (2) Ob ein Zeichen eintragungsfähig, unterscheidungskräftig, beschreibend, üblich,
sittenwidrig, täuschend oder verkehrsdurchgesetzt ist, geben Wertungsparameter (`Grundlagen.Wertung.Wertung`)
vor.

## Wertungen der Eintragungsfähigkeit und Ausschlussgründe (AP 177)

Sämtliche neun Felder von `Zeichen` sind `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`: `unterscheidungsgeeignet` (§ 1 Z 1), `darstellbar` (§ 1 Z 2),
`ohneUnterscheidungskraft` (§ 4 Abs 1 Z 3), `beschreibend` (§ 4 Abs 1 Z 4), `ueblich` (§ 4 Abs 1 Z 5),
`sittenwidrig` (§ 4 Abs 1 Z 7), `taeuschend` (§ 4 Abs 1 Z 8), `sonstigerAusschluss` (§ 4 Abs 1 Z 1, 6,
9 bis 12) und `verkehrsdurchgesetzt` (§ 4 Abs 2).

`Zeichen.eintragungsfaehigW` (Kleene-„und“ nach § 1), `Zeichen.nichtHeilbarW` (Kleene-„oder“ der nicht
heilbaren Gründe), `Zeichen.heilbarW` (Kleene-„oder“ der Z 3 bis 5) und `Zeichen.ausgeschlossenW`
berechnen die Prüfgruppen ohne stille Voreinstellung. Steht ein Ausschlussgrund fest (`eintragungsfaehigW = nein`,
`nichtHeilbarW = ja`, oder `heilbarW = ja` bei `verkehrsdurchgesetzt = nein`), liefert `registrierung`
`ausgeschlossen` unabhängig von noch offenen Wertungen. Steht die Eintragbarkeit fest (`eintragungsfaehigW = ja`,
`nichtHeilbarW = nein`, `heilbarW = nein`), liefert `registrierung` `eintragbar` auch bei offenem
`verkehrsdurchgesetzt`; bei `heilbarW = ja` und `verkehrsdurchgesetzt = ja` folgt
`eintragbarWegenVerkehrsdurchsetzung`. In allen übrigen Fällen liefert `registrierung` einen eigenen
Offen-Ausgang (`unterscheidungseignungOffen`, `darstellbarkeitOffen`, `eintragungsfaehigkeitOffen`,
`ausschlussgruendeOffen` oder `verkehrsdurchsetzungOffen`), nie `eintragbar` oder
`eintragbarWegenVerkehrsdurchsetzung` (`registrierung_bestimmt_bleibt`,
`registrierung_offen_bestimmt_nur_ausgeschlossen`, `registrierung_ausschlussgrund_offen_nur_ausgeschlossen`,
`registrierung_verkehr_offen_nie_durchsetzung`, `unterscheidungsgeeignet_bestimmt_bleibt`,
`darstellbar_bestimmt_bleibt`).

**Sicht ohne Grund `Zeichen.eintragbarW` (Paket F2, Issue #601, `eintragbarW_ja_gdw`, `eintragbarW_monoton_exakt`,
`eintragbarW_beispiele`):** Neben `registrierung` gibt es die Antwort auf die Frage, ob das Zeichen eintragbar ist (nach § 1 und § 4
Abs 1 und 2), als `Wertung` (die Verneinung von `Zeichen.ausgeschlossenW`): `ja` bei `eintragbar` und `eintragbarWegenVerkehrsdurchsetzung`
und bei `ausschlussgruendeOffen`, wo die Eintragbarkeit selbst feststeht (die sieben Fälle des Hinweises bei `registrierung`: `heilbarW`
offen, aber `verkehrsdurchgesetzt = ja`); `nein` genau bei `ausgeschlossen`; `offen` sonst. Im Gitter des Pakets (neun Wertungen je dreiwertig:
19 683 Eingaben) ist `registrierung` in 1 962 Fällen offen; davon ist die Sicht in 7 `ja` (alle `ausschlussgruendeOffen`), in 0 `nein`
(ein offenes Ergebnis ist nicht `ausgeschlossen`: `eintragbarW_nein_gdw`) und in 1 955 `offen`. Bestehende Ergebnisse ändern sich nicht. Mit dieser Sicht
und `hatVerbotsrecht` (Verletzung) ist Issue #601 vollständig erledigt. Regel dazu: AGENTS.md 3.2.

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Zeichen` enthält kein `Bool`-Feld mehr.
* `Benutzung.nachKenntnisVorbereitet : Bool := false` (Tatsachenparameter zu § 33a Abs 3: Vorbereitung
  erst nach Kenntnis vom möglichen Löschungsantrag; Voreinstellung `false` = permissiv für den
  Markeninhaber, die Benutzung bleibt nicht nach § 33a Abs 3 unberücksichtigt).
* Funktionsparameter ohne Voreinstellung (müssen ausdrücklich übergeben werden): `markenrechtBesteht`
  (`eingetragen`), `loeschbarWegenNichtbenutzung` (`gerechtfertigt`), `loeschbarWegenBoesglaeubigkeit`
  (`boesglaeubig`), `loeschungstatbestandGilt` (`beklagterBehauptetNichtbenutzung`,
  `inhaberBeweistBenutzung`), `kannSichWidersetzen` (`inKenntnis`, `boesglaeubigeAnmeldung`).

## Nicht modelliert

* Die weiteren Ausschlussgründe des § 4 Abs 1 (Z 1 Hoheitszeichen, Z 6 Formmarken, Z 9 bis 12
  Ursprungsbezeichnungen, Weine, Spezialitäten, Sortenbezeichnungen) außer als Sammelwertung
  `sonstigerAusschluss`, § 4 Abs 3, § 5, § 6.
* Das Registrierungsverfahren (§§ 16 ff, Widerspruch §§ 29a bis 29c), die Benutzungsschonfrist nach § 33a
  Abs 1a und 1b, Abs 2 (gesetzliche Beschränkungen des Verkehrs), Abs 4 (abweichende Benutzungsformen,
  Export), § 58 Abs 2 und 3, die Unionsmarke und internationale Registrierungen (§ 2 Abs 2 und 3).
* Die Löschung wegen Verfalls aus anderen Gründen, Nichtigkeit, Umschreibung (§ 11), Lizenzen (§ 14).

* @nicht-modelliert 10002180/p33a/abs1a: Beginn der Fünfjahresfrist nach Widerspruchsfrist oder -verfahren; die Funktion nimmt den Antragszeitpunkt und die Benutzungen als Eingabe
* @nicht-modelliert 10002180/p33a/abs1b: dieselbe Frage für Marken nach § 2 Abs 2; der Fristbeginn ist hier nicht gerechnet
* @nicht-modelliert 10002180/p33a/abs2: Rechtfertigung wegen gesetzlicher Verkehrsbeschränkungen geht als Eingabe `gerechtfertigt` ein
* @nicht-modelliert 10002180/p33a/abs4: Was als Benutzung gilt (abweichende Form, Export), ist Tatfrage; die Benutzung geht als Eingabe ein
* @nicht-modelliert 10002180/p58/abs1/satz2: angemeldete oder notorisch bekannte Marke als ältere Marke; die Funktion fragt nur Duldung und Bösgläubigkeit
* @nicht-modelliert 10002180/p58/abs2: Umkehrrecht des Inhabers der jüngeren Marke, hier nicht gerechnet
* @nicht-modelliert 10002180/p58/abs3: Verwirkung gegenüber einer jüngeren Unionsmarke nach Unionsrecht, hier nicht gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 4, 19, 33a, 34, 58 MSchG 1970, OGH RS0123518 | `verkehrsgeltung_heilt_nur_z3_z4_z5`, `spaetere_eintragung_kuerzerer_schutz`, `spaetere_eintragung_ein_monat_weniger`, `zusaetzliche_benutzung_nie_schlechter`, `verwirkung_fuenf_jahre`, `registrierung_bestimmt_bleibt`, `registrierung_ausschlussgrund_offen_nur_ausgeschlossen`, `registrierung_verkehr_offen_nie_durchsetzung` (verbleibendes Tatsachen-`Bool` mit Voreinstellung: `MarkSchG.Schutz.Benutzung.nachKenntnisVorbereitet` `false` = permissiv für Markeninhaber), `eintragbarW` (Sicht ohne Grund), `eintragbarW_exakt`

namespace AustrianLawLean.MarkSchG.Schutz

/-- Ergebnis der Prüfung, ob ein Zeichen eingetragen werden kann (§ 1, § 4). „Nicht eintragbar“ ist ein
    eigenes Ergebnis, kein „erlaubt“. -/
inductive Registrierung where
  /-- Kein Ausschlussgrund nach § 4 Abs 1 (`nichtHeilbarW = nein` und `heilbarW = nein`) und
      eintragungsfähig nach § 1 (`ja` bei beiden Wertungen). -/
  | eintragbar
  /-- Nur wegen Verkehrsdurchsetzung (§ 4 Abs 2) eintragbar: § 1 ist erfüllt, kein nicht heilbarer
      Ausschlussgrund liegt vor, mindestens einer der Gründe Z 3, 4 oder 5 liegt vor, und das Zeichen
      hat im Inland Unterscheidungskraft erworben (`verkehrsdurchgesetzt = ja`). -/
  | eintragbarWegenVerkehrsdurchsetzung
  /-- Ausgeschlossen. -/
  | ausgeschlossen
  /-- `unterscheidungsgeeignet` (§ 1 Z 1) ist offen (`darstellbar = ja`, ggf. sind auch Wertungen nach § 4
      offen), und kein Ausschlussgrund steht fest (AP 177). -/
  | unterscheidungseignungOffen
  /-- `darstellbar` (§ 1 Z 2) ist offen (`unterscheidungsgeeignet = ja`, ggf. sind auch Wertungen nach § 4
      offen), und kein Ausschlussgrund steht fest (AP 177). -/
  | darstellbarkeitOffen
  /-- Beide Wertungen der Eintragungsfähigkeit nach § 1 (`unterscheidungsgeeignet` und `darstellbar`) sind
      offen (ggf. neben Wertungen nach § 4), und kein Ausschlussgrund steht fest (AP 177). -/
  | eintragungsfaehigkeitOffen
  /-- § 1 ist erfüllt (`ja` bei beiden Wertungen) und kein Ausschlussgrund steht fest, aber mindestens eine
      Ausschlussgrund-Wertung nach § 4 Abs 1 (`nichtHeilbarW` oder `heilbarW`) ist offen (AP 177). Hinweis:
      In den 7 Fällen mit `nichtHeilbarW = .nein`, `heilbarW = .offen` und `verkehrsdurchgesetzt = .ja` steht
      die Eintragbarkeit selbst bereits fest (`ausgeschlossenW = .nein`); offen ist dort nur der
      Konstruktor/das Etikett (`eintragbar` gegenüber `eintragbarWegenVerkehrsdurchsetzung`), weil ein festes
      Etikett gegen die Verfeinerungs-Monotonie verstieße; die Sicht `Zeichen.eintragbarW` sagt dort `ja`. -/
  | ausschlussgruendeOffen
  /-- § 1 ist erfüllt, kein nicht heilbarer Grund liegt vor, ein heilbarer Grund nach § 4 Abs 1 Z 3, 4
      oder 5 liegt vor, aber die Verkehrsdurchsetzung nach § 4 Abs 2 (`verkehrsdurchgesetzt`) ist offen
      (AP 177). -/
  | verkehrsdurchsetzungOffen
  deriving DecidableEq, Repr

/-- Ist das Ergebnis der Registrierungsprüfung offen (hängt es an mindestens einer noch nicht entschiedenen
    Wertung nach § 1 oder § 4)? -/
def Registrierung.istOffen : Registrierung → Prop
  | .unterscheidungseignungOffen | .darstellbarkeitOffen | .eintragungsfaehigkeitOffen
  | .ausschlussgruendeOffen | .verkehrsdurchsetzungOffen => True
  | _ => False

instance (r : Registrierung) : Decidable r.istOffen := by
  cases r <;> unfold Registrierung.istOffen <;> infer_instance

/-- Die Wertungsparameter eines Zeichens (§§ 1, 4 MSchG). Alle neun Felder haben den Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen` (keine stille Entscheidung). -/
structure Zeichen where
  /-- § 1 Z 1: geeignet, Waren oder Dienstleistungen eines Unternehmens von denen anderer zu
      unterscheiden (Wertung, Voreinstellung `offen`). -/
  unterscheidungsgeeignet : Grundlagen.Wertung.Wertung := .offen
  /-- § 1 Z 2: im Markenregister klar und eindeutig darstellbar (Wertung, Voreinstellung `offen`). -/
  darstellbar : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 Z 3: keine Unterscheidungskraft (Wertung, Voreinstellung `offen`). -/
  ohneUnterscheidungskraft : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 Z 4: besteht ausschließlich aus beschreibenden Angaben (Wertung, Voreinstellung `offen`). -/
  beschreibend : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 Z 5: besteht ausschließlich aus üblichen Angaben (Wertung, Voreinstellung `offen`). -/
  ueblich : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 Z 7: verstößt gegen die öffentliche Ordnung oder die guten Sitten (Wertung, Voreinstellung
      `offen`). -/
  sittenwidrig : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 Z 8: geeignet, das Publikum zu täuschen (Wertung, Voreinstellung `offen`). -/
  taeuschend : Grundlagen.Wertung.Wertung := .offen
  /-- Sonstige Ausschlussgründe des § 4 Abs 1 (Z 1, 6, 9 bis 12; Sammelwertung, Voreinstellung `offen`). -/
  sonstigerAusschluss : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 2: innerhalb der beteiligten Verkehrskreise vor der Anmeldung infolge der Benutzung Unterscheidungskraft im Inland
      erworben (Wertung, Voreinstellung `offen`). Ist die Leistung nicht örtlich beschränkt, verlangt die Rechtsprechung die
      Voraussetzungen im ganzen Bundesgebiet (RS0066690). -/
  verkehrsdurchgesetzt : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Eintragungsfähigkeit nach § 1 MSchG als `Wertung`: Kleene-„und“ von `unterscheidungsgeeignet` (Z 1) und
    `darstellbar` (Z 2).
    @key 10002180/p1/t1/satz1
    @key 10002180/p4/abs1/z2 -/
def Zeichen.eintragungsfaehigW (z : Zeichen) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und z.unterscheidungsgeeignet z.darstellbar

/-- Nicht durch Verkehrsdurchsetzung heilbare Ausschlussgründe des § 4 Abs 1 (Z 7, Z 8 und sonstige) als
    Kleene-„oder“.
    @key 10002180/p4/abs1/z7
    @key 10002180/p4/abs1/z8 -/
def Zeichen.nichtHeilbarW (z : Zeichen) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder z.sittenwidrig
    (Grundlagen.Wertung.Wertung.oder z.taeuschend z.sonstigerAusschluss)

/-- Durch Verkehrsdurchsetzung (§ 4 Abs 2) heilbare Ausschlussgründe des § 4 Abs 1 (Z 3, Z 4, Z 5) als
    Kleene-„oder“.
    @key 10002180/p4/abs1/z3
    @key 10002180/p4/abs1/z4
    @key 10002180/p4/abs1/z5 -/
def Zeichen.heilbarW (z : Zeichen) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder z.ohneUnterscheidungskraft
    (Grundlagen.Wertung.Wertung.oder z.beschreibend z.ueblich)

/-- Steht der Ausschluss nach § 1, § 4 Abs 1 und 2 fest (`ja`), ist er ausgeschlossen (`nein`) oder offen?
    Kleene-Formel: `¬eintragungsfaehigW ∨ nichtHeilbarW ∨ (heilbarW ∧ ¬verkehrsdurchgesetzt)`. -/
def Zeichen.ausgeschlossenW (z : Zeichen) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.nicht z.eintragungsfaehigW)
    (Grundlagen.Wertung.Wertung.oder z.nichtHeilbarW
      (Grundlagen.Wertung.Wertung.und z.heilbarW (Grundlagen.Wertung.Wertung.nicht z.verkehrsdurchgesetzt)))

/-- Informationsordnung auf `Zeichen`: `z'` verfeinert `z`, wenn jede der neun Wertungen verfeinert wird. -/
def Zeichen.Verfeinert (z z' : Zeichen) : Prop :=
  Grundlagen.Wertung.Wertung.Verfeinert z.unterscheidungsgeeignet z'.unterscheidungsgeeignet ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.darstellbar z'.darstellbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.ohneUnterscheidungskraft z'.ohneUnterscheidungskraft ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.beschreibend z'.beschreibend ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.ueblich z'.ueblich ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.sittenwidrig z'.sittenwidrig ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.taeuschend z'.taeuschend ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.sonstigerAusschluss z'.sonstigerAusschluss ∧
  Grundlagen.Wertung.Wertung.Verfeinert z.verkehrsdurchgesetzt z'.verkehrsdurchgesetzt

/-- **Satz (Monotonie von `Zeichen.eintragungsfaehigW`, AP 177):** Verfeinerung der Eingaben verfeinert die
    Eintragungsfähigkeit nach § 1. -/
theorem eintragungsfaehigW_mono {z z' : Zeichen} (h : z.Verfeinert z') :
    Grundlagen.Wertung.Wertung.Verfeinert z.eintragungsfaehigW z'.eintragungsfaehigW :=
  Grundlagen.Wertung.Wertung.und_mono h.1 h.2.1

/-- **Satz (Monotonie von `Zeichen.nichtHeilbarW`, AP 177):** Verfeinerung der Eingaben verfeinert die
    nicht heilbaren Ausschlussgründe. -/
theorem nichtHeilbarW_mono {z z' : Zeichen} (h : z.Verfeinert z') :
    Grundlagen.Wertung.Wertung.Verfeinert z.nichtHeilbarW z'.nichtHeilbarW :=
  Grundlagen.Wertung.Wertung.oder_mono h.2.2.2.2.2.1
    (Grundlagen.Wertung.Wertung.oder_mono h.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2.1)

/-- **Satz (Monotonie von `Zeichen.heilbarW`, AP 177):** Verfeinerung der Eingaben verfeinert die heilbaren
    Ausschlussgründe (Z 3 bis 5). -/
theorem heilbarW_mono {z z' : Zeichen} (h : z.Verfeinert z') :
    Grundlagen.Wertung.Wertung.Verfeinert z.heilbarW z'.heilbarW :=
  Grundlagen.Wertung.Wertung.oder_mono h.2.2.1
    (Grundlagen.Wertung.Wertung.oder_mono h.2.2.2.1 h.2.2.2.2.1)

/-- **Satz (Monotonie von `Zeichen.ausgeschlossenW`, AP 177):** Verfeinerung der Eingaben verfeinert das
    Ausschlussurteil. -/
theorem ausgeschlossenW_mono {z z' : Zeichen} (h : z.Verfeinert z') :
    Grundlagen.Wertung.Wertung.Verfeinert z.ausgeschlossenW z'.ausgeschlossenW :=
  Grundlagen.Wertung.Wertung.oder_mono
    (Grundlagen.Wertung.Wertung.nicht_mono (eintragungsfaehigW_mono h))
    (Grundlagen.Wertung.Wertung.oder_mono (nichtHeilbarW_mono h)
      (Grundlagen.Wertung.Wertung.und_mono (heilbarW_mono h)
        (Grundlagen.Wertung.Wertung.nicht_mono h.2.2.2.2.2.2.2.2)))

/-- Kern der Prüfung über drei Gruppen von Gründen: `nichtheilbar` (Gründe, die § 4 Abs 2 nicht
    heilt), `heilbar` (Z 3, 4, 5) und `verkehr` (Verkehrsdurchsetzung). -/
def registrierungAus (nichtheilbar heilbar verkehr : Bool) : Registrierung :=
  if nichtheilbar then .ausgeschlossen
  else if heilbar then (if verkehr then .eintragbarWegenVerkehrsdurchsetzung else .ausgeschlossen)
  else .eintragbar

/-- § 1 und § 4 Abs 1 und 2: Kann das Zeichen registriert werden? Steht ein Ausschlussgrund fest
    (`Zeichen.ausgeschlossenW = ja`: § 1 verneint, nicht heilbarer Grund `ja`, oder heilbarer Grund `ja`
    bei `verkehrsdurchgesetzt = nein`), ist das Ergebnis `ausgeschlossen`. Sonst werden zuerst offene
    Wertungen nach § 1 ausgewiesen (`unterscheidungseignungOffen`, `darstellbarkeitOffen`,
    `eintragungsfaehigkeitOffen`), danach offene Ausschlussgründe nach § 4 Abs 1 (`ausschlussgruendeOffen`)
    und eine offene Verkehrsdurchsetzung nach § 4 Abs 2 (`verkehrsdurchsetzungOffen`). Nur wenn § 1 erfüllt
    ist und alle Ausschlussgründe verneint sind (oder ein heilbarer Grund mit `verkehrsdurchgesetzt = ja`
    geheilt ist), folgt `eintragbar` bzw. `eintragbarWegenVerkehrsdurchsetzung`. Hinweis: In den 7 Fällen mit
    § 1 = `ja`, `nichtHeilbarW = .nein`, `heilbarW = .offen` und `verkehrsdurchgesetzt = .ja` liefert
    `registrierung` `ausschlussgruendeOffen`, obwohl die Eintragbarkeit selbst schon feststeht — offen ist dort
    nur der Konstruktor/das Etikett (`eintragbar` gegenüber `eintragbarWegenVerkehrsdurchsetzung`), weil ein
    festes Etikett gegen die Verfeinerungs-Monotonie verstieße. **§ 5** (Marken mit Wappen oder Auszeichnungen als Bestandteil) ist nicht
    enthalten: siehe `Eintragung.eintragbarSamtParagraf5`.
    @key 10002180/p4/abs2 -/
def registrierung (z : Zeichen) : Registrierung :=
  if z.ausgeschlossenW == .ja then .ausgeschlossen
  else match z.unterscheidungsgeeignet, z.darstellbar with
  | .offen, .ja => .unterscheidungseignungOffen
  | .ja, .offen => .darstellbarkeitOffen
  | .offen, .offen => .eintragungsfaehigkeitOffen
  | .ja, .ja =>
      match z.nichtHeilbarW, z.heilbarW, z.verkehrsdurchgesetzt with
      | .nein, .nein, _ => .eintragbar
      | .nein, .ja, .ja => .eintragbarWegenVerkehrsdurchsetzung
      | .nein, .ja, .offen => .verkehrsdurchsetzungOffen
      | _, _, _ => .ausschlussgruendeOffen
  | .nein, _ | _, .nein => .ausgeschlossen

/-- **Satz (Entfaltung für entschiedene Wertungen, AP 177):** Sind alle neun Wertungen entschieden
    (`ofBool`), rechnet `registrierung` für § 1 = `ja` wie `registrierungAus`; fehlt ein Merkmal des § 1,
    ist das Zeichen `ausgeschlossen`. -/
theorem registrierung_entschieden (u d z3 z4 z5 z7 z8 s v : Bool) :
    let z : Zeichen :=
      { unterscheidungsgeeignet := Grundlagen.Wertung.Wertung.ofBool u
        darstellbar := Grundlagen.Wertung.Wertung.ofBool d
        ohneUnterscheidungskraft := Grundlagen.Wertung.Wertung.ofBool z3
        beschreibend := Grundlagen.Wertung.Wertung.ofBool z4
        ueblich := Grundlagen.Wertung.Wertung.ofBool z5
        sittenwidrig := Grundlagen.Wertung.Wertung.ofBool z7
        taeuschend := Grundlagen.Wertung.Wertung.ofBool z8
        sonstigerAusschluss := Grundlagen.Wertung.Wertung.ofBool s
        verkehrsdurchgesetzt := Grundlagen.Wertung.Wertung.ofBool v }
    registrierung z =
      if u && d then registrierungAus (z7 || z8 || s) (z3 || z4 || z5) v else .ausgeschlossen := by
  dsimp only
  unfold registrierung Zeichen.ausgeschlossenW Zeichen.eintragungsfaehigW
    Zeichen.nichtHeilbarW Zeichen.heilbarW
  simp only [(Grundlagen.Wertung.Wertung.bool_vertraeglich _ _).1,
    (Grundlagen.Wertung.Wertung.bool_vertraeglich _ _).2.1,
    (Grundlagen.Wertung.Wertung.bool_vertraeglich _ true).2.2]
  have h1 : (z7 || z8 || s) = (z7 || (z8 || s)) := by cases z7 <;> cases z8 <;> cases s <;> rfl
  have h2 : (z3 || z4 || z5) = (z3 || (z4 || z5)) := by cases z3 <;> cases z4 <;> cases z5 <;> rfl
  rw [h1, h2]
  generalize (z7 || (z8 || s)) = nh
  generalize (z3 || (z4 || z5)) = hb
  cases u <;> cases d <;> cases nh <;> cases hb <;> cases v <;> rfl

/-- **Satz (bestimmt bleibt bestimmt, allgemein, AP 177):** Ist das Ergebnis von `registrierung` für `z`
    schon bestimmt (kein Offen-Ausgang), so bleibt es bei jeder Verfeinerung `z'` der neun Wertungen
    gleich. -/
theorem registrierung_bestimmt_bleibt {z z' : Zeichen} (h : z.Verfeinert z')
    (hb : ¬ (registrierung z).istOffen) : registrierung z' = registrierung z := by
  have ha := ausgeschlossenW_mono h
  have hn := nichtHeilbarW_mono h
  have hh := heilbarW_mono h
  have hu := h.1
  have hd := h.2.1
  have hv := h.2.2.2.2.2.2.2.2
  unfold registrierung at hb ⊢
  by_cases ha1 : z.ausgeschlossenW = .ja
  · have ha2 : z'.ausgeschlossenW = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ha (by simp [ha1])).symm.trans ha1
    simp [ha1, ha2]
  · simp only [ha1, beq_iff_eq, ↓reduceIte] at hb ⊢
    cases hu1 : z.unterscheidungsgeeignet <;> cases hd1 : z.darstellbar <;>
      simp only [hu1, hd1, Registrierung.istOffen] at hb ⊢
    · have hu2 : z'.unterscheidungsgeeignet = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hu (by simp [hu1])).symm.trans hu1
      have hd2 : z'.darstellbar = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hd (by simp [hd1])).symm.trans hd1
      cases hn1 : z.nichtHeilbarW <;> cases hh1 : z.heilbarW <;> cases hv1 : z.verkehrsdurchgesetzt <;>
        simp only [hn1, hh1, hv1] at hb ⊢
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · have hn2 : z'.nichtHeilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hn (by simp [hn1])).symm.trans hn1
        have hh2 : z'.heilbarW = .ja :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hh (by simp [hh1])).symm.trans hh1
        have hv2 : z'.verkehrsdurchgesetzt = .ja :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hv (by simp [hv1])).symm.trans hv1
        have ha2 : z'.ausgeschlossenW ≠ .ja := by
          simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu2, hd2, hn2, hh2, hv2,
            Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
            Grundlagen.Wertung.Wertung.nicht]
        simp [ha2, hu2, hd2, hn2, hh2, hv2]
      · exact absurd trivial hb
      · exact absurd trivial hb
      · have hn2 : z'.nichtHeilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hn (by simp [hn1])).symm.trans hn1
        have hh2 : z'.heilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hh (by simp [hh1])).symm.trans hh1
        have ha2 : z'.ausgeschlossenW ≠ .ja := by
          cases hzv : z'.verkehrsdurchgesetzt <;>
          simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu2, hd2, hn2, hh2, hzv,
            Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
            Grundlagen.Wertung.Wertung.nicht]
        simp [ha2, hu2, hd2, hn2, hh2]
      · have hn2 : z'.nichtHeilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hn (by simp [hn1])).symm.trans hn1
        have hh2 : z'.heilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hh (by simp [hh1])).symm.trans hh1
        have ha2 : z'.ausgeschlossenW ≠ .ja := by
          cases hzv : z'.verkehrsdurchgesetzt <;>
          simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu2, hd2, hn2, hh2, hzv,
            Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
            Grundlagen.Wertung.Wertung.nicht]
        simp [ha2, hu2, hd2, hn2, hh2]
      · have hn2 : z'.nichtHeilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hn (by simp [hn1])).symm.trans hn1
        have hh2 : z'.heilbarW = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hh (by simp [hh1])).symm.trans hh1
        have ha2 : z'.ausgeschlossenW ≠ .ja := by
          cases hzv : z'.verkehrsdurchgesetzt <;>
          simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu2, hd2, hn2, hh2, hzv,
            Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
            Grundlagen.Wertung.Wertung.nicht]
        simp [ha2, hu2, hd2, hn2, hh2]
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
      · exact absurd trivial hb
    · exfalso; apply ha1
      simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu1, hd1,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.nicht]
    · exact absurd trivial hb
    · exfalso; apply ha1
      simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu1, hd1,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.nicht]
    · exfalso; apply ha1
      simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu1, hd1,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.nicht]
    · exfalso; apply ha1
      simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu1, hd1,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.nicht]
    · exact absurd trivial hb
    · exfalso; apply ha1
      simp [Zeichen.ausgeschlossenW, Zeichen.eintragungsfaehigW, hu1, hd1,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.nicht]
    · exact absurd trivial hb

/-- **Satz (offene Wertung `unterscheidungsgeeignet`, AP 177):** Ist das Zeichen bei offener
    Unterscheidungseignung schon `ausgeschlossen`, so bleibt es bei jeder Entscheidung der Wertung dabei.
    Die Wertung muss dann nicht entschieden werden. -/
theorem registrierung_offen_ausgeschlossen_bleibt (z : Zeichen) (w : Grundlagen.Wertung.Wertung)
    (h : z.unterscheidungsgeeignet = .offen) (hb : registrierung z = .ausgeschlossen) :
    registrierung { z with unterscheidungsgeeignet := w } = .ausgeschlossen := by
  have hv : z.Verfeinert { z with unterscheidungsgeeignet := w } := by
    refine ⟨?_, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w
  rw [registrierung_bestimmt_bleibt hv (by simp [hb, Registrierung.istOffen]), hb]

/-- **Satz (offene §-1-Wertung erlaubt nur Ausschluss als bestimmtes Ergebnis, AP 177):** Ist mindestens eine
    Wertung nach § 1 (`unterscheidungsgeeignet` oder `darstellbar`) offen und das Ergebnis von `registrierung`
    dennoch nicht offen (`¬ (registrierung z).istOffen`), so steht zwingend `ausgeschlossen` fest (nie
    `eintragbar` und nie `eintragbarWegenVerkehrsdurchsetzung`). -/
theorem registrierung_offen_bestimmt_nur_ausgeschlossen (z : Zeichen)
    (ho : z.unterscheidungsgeeignet = .offen ∨ z.darstellbar = .offen)
    (hb : ¬ (registrierung z).istOffen) :
    registrierung z = .ausgeschlossen := by
  unfold registrierung at hb ⊢
  generalize z.ausgeschlossenW = a at hb ⊢
  cases a <;> cases hu : z.unterscheidungsgeeignet <;> cases hd : z.darstellbar <;>
    simp_all [Registrierung.istOffen]

/-- **Satz (offener Ausschlussgrund nach § 4 Abs 1 erlaubt nur Ausschluss als bestimmtes Ergebnis, AP 177):**
    Ist `nichtHeilbarW` oder `heilbarW` offen und das Ergebnis von `registrierung` dennoch nicht offen, so
    steht zwingend `ausgeschlossen` fest (nie `eintragbar` und nie `eintragbarWegenVerkehrsdurchsetzung`). -/
theorem registrierung_ausschlussgrund_offen_nur_ausgeschlossen (z : Zeichen)
    (ho : z.nichtHeilbarW = .offen ∨ z.heilbarW = .offen)
    (hb : ¬ (registrierung z).istOffen) :
    registrierung z = .ausgeschlossen := by
  unfold registrierung at hb ⊢
  generalize z.ausgeschlossenW = a at hb ⊢
  generalize hn : z.nichtHeilbarW = n at ho hb ⊢
  generalize hh : z.heilbarW = h at ho hb ⊢
  cases a <;> cases hu : z.unterscheidungsgeeignet <;> cases hd : z.darstellbar <;>
    cases n <;> cases h <;> cases hv : z.verkehrsdurchgesetzt <;>
    simp_all [Registrierung.istOffen]

/-- **Satz (offene Verkehrsdurchsetzung ergibt nie `eintragbarWegenVerkehrsdurchsetzung`, AP 177):** Ist
    `verkehrsdurchgesetzt` offen, kann das Zeichen nie `eintragbarWegenVerkehrsdurchsetzung` sein (wohl aber
    `eintragbar`, wenn kein heilbarer Ausschlussgrund vorliegt, oder `ausgeschlossen`, wenn ein anderer Grund
    greift). -/
theorem registrierung_verkehr_offen_nie_durchsetzung (z : Zeichen)
    (ho : z.verkehrsdurchgesetzt = .offen) :
    registrierung z ≠ .eintragbarWegenVerkehrsdurchsetzung := by
  unfold registrierung
  generalize z.ausgeschlossenW = a
  generalize z.nichtHeilbarW = n
  generalize z.heilbarW = h
  cases a <;> cases hu : z.unterscheidungsgeeignet <;> cases hd : z.darstellbar <;>
    cases n <;> cases h <;> simp [ho]

/-- **Satz (bestimmt bleibt bestimmt, `unterscheidungsgeeignet`, AP 177):** Ist `unterscheidungsgeeignet`
    offen und steht das Ergebnis von `registrierung` schon fest (kein Offen-Ausgang), bleibt es bei jeder
    Entscheidung gleich. -/
theorem unterscheidungsgeeignet_bestimmt_bleibt (z : Zeichen) (w : Grundlagen.Wertung.Wertung)
    (h : z.unterscheidungsgeeignet = .offen) (hb : ¬ (registrierung z).istOffen) :
    registrierung { z with unterscheidungsgeeignet := w } = registrierung z := by
  apply registrierung_bestimmt_bleibt _ hb
  refine ⟨?_, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- **Satz (bestimmt bleibt bestimmt, `darstellbar`, AP 177):** Ist `darstellbar` offen und steht das
    Ergebnis von `registrierung` schon fest (kein Offen-Ausgang), bleibt es bei jeder Entscheidung von
    `darstellbar` gleich. -/
theorem darstellbar_bestimmt_bleibt (z : Zeichen) (w : Grundlagen.Wertung.Wertung)
    (h : z.darstellbar = .offen) (hb : ¬ (registrierung z).istOffen) :
    registrierung { z with darstellbar := w } = registrierung z := by
  apply registrierung_bestimmt_bleibt _ hb
  refine ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, ?_,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- Befund: Verkehrsdurchsetzung heilt nur die Gründe der Z 3, 4 und 5, nie die der Z 2, 7, 8 (und die
    übrigen). -/
theorem verkehrsgeltung_heilt_nur_z3_z4_z5 (h v : Bool) :
    registrierungAus true h v = .ausgeschlossen ∧
    registrierungAus false true true = .eintragbarWegenVerkehrsdurchsetzung ∧
    registrierungAus false true false = .ausgeschlossen := by
  cases h <;> cases v <;> simp [registrierungAus]

/-- Befund: Mit Verkehrsdurchsetzung ist ein Zeichen nie schlechter gestellt als ohne: Was ohne sie
    nicht ausgeschlossen ist, ist es mit ihr auch nicht. -/
theorem verkehr_nie_schlechter (n h : Bool)
    (hz : registrierungAus n h false ≠ .ausgeschlossen) :
    registrierungAus n h true ≠ .ausgeschlossen := by
  cases n <;> cases h <;> simp_all [registrierungAus]

/-- Beispiele (Nicht-Leerheit): alle drei entschiedenen Ausgänge bei ausdrücklich entschiedenen Wertungen
    nach §§ 1 und 4 MSchG (Angenommen: alle jeweils nicht greifenden Ausschlussgründe ausdrücklich `.nein`;
    `verkehrsdurchgesetzt` bleibt im ersten Fall offen und entscheidet ohne heilbaren Grund nichts). -/
example :
    let klar : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein,
        sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein }
    registrierung klar = .eintragbar ∧
    registrierung { klar with beschreibend := .ja, verkehrsdurchgesetzt := .ja }
      = .eintragbarWegenVerkehrsdurchsetzung ∧
    registrierung { klar with beschreibend := .ja, verkehrsdurchgesetzt := .nein } = .ausgeschlossen ∧
    registrierung { klar with taeuschend := .ja, verkehrsdurchgesetzt := .ja } = .ausgeschlossen ∧
    registrierung { klar with darstellbar := .nein } = .ausgeschlossen ∧
    registrierung { klar with unterscheidungsgeeignet := .nein } = .ausgeschlossen := by
  decide

/-- **Beispiel (offene Wertungen, AP 177):** Alle fünf Offen-Ausgänge kommen vor: beide §-1-Wertungen offen
    (`eintragungsfaehigkeitOffen`), nur `unterscheidungsgeeignet` offen (`unterscheidungseignungOffen`),
    nur `darstellbar` offen (`darstellbarkeitOffen`), § 1 erfüllt bei offenen §-4-Abs-1-Gründen
    (`ausschlussgruendeOffen`) und heilbarer Grund ohne entschiedene Verkehrsdurchsetzung
    (`verkehrsdurchsetzungOffen`). Was bei offenen Wertungen feststeht: `taeuschend = ja`,
    `beschreibend = ja` bei `verkehrsdurchgesetzt = nein`, oder ein `nein` nach § 1 erzwingt sofort
    `ausgeschlossen`; ein vollständig verneinter § 4 Abs 1 ergibt `eintragbar` auch bei offener
    Verkehrsdurchsetzung. -/
theorem registrierung_offen_beispiele :
    let keinNichtHeilbar : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein }
    registrierung {} = .eintragungsfaehigkeitOffen ∧
    registrierung { darstellbar := .ja } = .unterscheidungseignungOffen ∧
    registrierung { unterscheidungsgeeignet := .ja } = .darstellbarkeitOffen ∧
    registrierung { unterscheidungsgeeignet := .ja, darstellbar := .ja } = .ausschlussgruendeOffen ∧
    registrierung { keinNichtHeilbar with beschreibend := .ja } = .verkehrsdurchsetzungOffen ∧
    registrierung { keinNichtHeilbar with
      ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein } = .eintragbar ∧
    registrierung { taeuschend := .ja } = .ausgeschlossen ∧
    registrierung { taeuschend := .ja, unterscheidungsgeeignet := .ja, darstellbar := .ja }
      = .ausgeschlossen ∧
    registrierung { beschreibend := .ja, verkehrsdurchgesetzt := .nein } = .ausgeschlossen ∧
    registrierung { beschreibend := .ja, verkehrsdurchgesetzt := .ja, darstellbar := .ja }
      = .unterscheidungseignungOffen ∧
    registrierung { beschreibend := .ja, verkehrsdurchgesetzt := .ja, unterscheidungsgeeignet := .ja }
      = .darstellbarkeitOffen ∧
    registrierung { beschreibend := .ja, verkehrsdurchgesetzt := .ja } = .eintragungsfaehigkeitOffen ∧
    registrierung { keinNichtHeilbar with beschreibend := .ja, verkehrsdurchgesetzt := .ja }
      = .eintragbarWegenVerkehrsdurchsetzung ∧
    registrierung { darstellbar := .nein } = .ausgeschlossen ∧
    registrierung { unterscheidungsgeeignet := .nein } = .ausgeschlossen := by
  decide

/-- `registrierung_bestimmt_bleibt` angewendet — Zweig `ausgeschlossen` (Nicht-Leerheit: alle übrigen
    Wertungen offen, `taeuschend = ja` entscheidet `ausgeschlossen`). -/
example : registrierung { taeuschend := .ja, unterscheidungsgeeignet := .ja, darstellbar := .ja } =
    registrierung { taeuschend := .ja } :=
  registrierung_bestimmt_bleibt
    ⟨Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `registrierung_bestimmt_bleibt` angewendet — Zweig `eintragbar` (Nicht-Leerheit: `verkehrsdurchgesetzt`
    offen, alle Ausschlussgründe `.nein`, § 1 `.ja` -> Entscheidung von `verkehrsdurchgesetzt` ändert nichts). -/
example :
    let z : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein,
        sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein }
    registrierung { z with verkehrsdurchgesetzt := .nein } = registrierung z :=
  registrierung_bestimmt_bleibt
    ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _⟩ (by decide)

/-- `registrierung_bestimmt_bleibt` angewendet — Zweig `eintragbarWegenVerkehrsdurchsetzung`
    (Nicht-Leerheit: `beschreibend = ja` und `verkehrsdurchgesetzt = ja` entscheiden bei verneinten nicht
    heilbaren Gründen unabhängig von den noch offenen Feldern `ohneUnterscheidungskraft` und `ueblich`). -/
example :
    let z : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        beschreibend := .ja, sittenwidrig := .nein, taeuschend := .nein,
        sonstigerAusschluss := .nein, verkehrsdurchgesetzt := .ja }
    registrierung { z with ohneUnterscheidungskraft := .nein, ueblich := .nein } = registrierung z :=
  registrierung_bestimmt_bleibt
    ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `registrierung_offen_ausgeschlossen_bleibt` angewendet (Nicht-Leerheit: Wertung offen, Ergebnis
    `ausgeschlossen`). -/
example : registrierung { taeuschend := .ja, unterscheidungsgeeignet := .ja } = .ausgeschlossen :=
  registrierung_offen_ausgeschlossen_bleibt { taeuschend := .ja } .ja rfl (by decide)

/-- `registrierung_offen_bestimmt_nur_ausgeschlossen` angewendet (Nicht-Leerheit: `darstellbar` offen,
    `taeuschend = ja`). -/
example : registrierung { unterscheidungsgeeignet := .ja, taeuschend := .ja } = .ausgeschlossen :=
  registrierung_offen_bestimmt_nur_ausgeschlossen { unterscheidungsgeeignet := .ja, taeuschend := .ja }
    (Or.inr rfl) (by decide)

/-- `registrierung_ausschlussgrund_offen_nur_ausgeschlossen` angewendet (Nicht-Leerheit: `beschreibend`
    offen, `darstellbar = nein` schließt aus). -/
example : registrierung { unterscheidungsgeeignet := .ja, darstellbar := .nein } = .ausgeschlossen :=
  registrierung_ausschlussgrund_offen_nur_ausgeschlossen
    { unterscheidungsgeeignet := .ja, darstellbar := .nein } (Or.inr rfl) (by decide)

/-- `registrierung_verkehr_offen_nie_durchsetzung` angewendet (Nicht-Leerheit: `verkehrsdurchgesetzt` offen,
    `beschreibend = ja`). -/
example :
    let z : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein,
        beschreibend := .ja }
    registrierung z ≠ .eintragbarWegenVerkehrsdurchsetzung :=
  registrierung_verkehr_offen_nie_durchsetzung _ rfl

/-- `unterscheidungsgeeignet_bestimmt_bleibt` angewendet (Nicht-Leerheit: `unterscheidungsgeeignet` offen,
    `darstellbar = nein`). -/
example : registrierung { darstellbar := .nein, unterscheidungsgeeignet := .ja } =
    registrierung { darstellbar := .nein } :=
  unterscheidungsgeeignet_bestimmt_bleibt { darstellbar := .nein } .ja rfl (by decide)

/-- `darstellbar_bestimmt_bleibt` angewendet (Nicht-Leerheit: `darstellbar` offen,
    `unterscheidungsgeeignet = nein`). -/
example : registrierung { unterscheidungsgeeignet := .nein, darstellbar := .ja } =
    registrierung { unterscheidungsgeeignet := .nein } :=
  darstellbar_bestimmt_bleibt { unterscheidungsgeeignet := .nein } .ja rfl (by decide)

/-! ## Sicht ohne Grund: Ist das Zeichen eintragbar? (Paket F2, Bericht A1, Issue #601) -/

/-- **Sicht `…W` neben `registrierung` (Paket F2):** Ist das Zeichen nach § 1 und § 4 Abs 1 und 2 eintragbar? Die Verneinung von
    `Zeichen.ausgeschlossenW`. `ja` bei `eintragbar` und `eintragbarWegenVerkehrsdurchsetzung` und bei `ausschlussgruendeOffen`, wo die
    Eintragbarkeit selbst feststeht (`heilbarW` offen, aber durch `verkehrsdurchgesetzt = ja` geheilt); `nein` genau bei `ausgeschlossen`;
    `offen` sonst. Ändert kein bestehendes Ergebnis. -/
def Zeichen.eintragbarW (z : Zeichen) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.nicht z.ausgeschlossenW

/-- Das Zeichen als Eingabe (Schnittstelle `Grundlagen.WertungSchnittstelle`): `z'` verfeinert `z`, wenn jede der neun Wertungen
    verfeinert wird (`Zeichen.Verfeinert`); entschieden heißt: keine der neun ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Zeichen :=
  ⟨Zeichen.Verfeinert, fun z =>
    z.unterscheidungsgeeignet ≠ .offen ∧ z.darstellbar ≠ .offen ∧ z.ohneUnterscheidungskraft ≠ .offen ∧
    z.beschreibend ≠ .offen ∧ z.ueblich ≠ .offen ∧ z.sittenwidrig ≠ .offen ∧ z.taeuschend ≠ .offen ∧
    z.sonstigerAusschluss ≠ .offen ∧ z.verkehrsdurchgesetzt ≠ .offen⟩

/-- **Satz (Sicht und Ergebnis):** `Zeichen.eintragbarW` ist `ja` genau dann, wenn `registrierung` `eintragbar` oder
    `eintragbarWegenVerkehrsdurchsetzung` ist, oder `ausschlussgruendeOffen`, aber ein Ausschluss ist fest verneint
    (`ausgeschlossenW = nein`). -/
theorem eintragbarW_ja_gdw (z : Zeichen) :
    z.eintragbarW = .ja ↔
      (registrierung z = .eintragbar ∨ registrierung z = .eintragbarWegenVerkehrsdurchsetzung ∨
        (registrierung z = .ausschlussgruendeOffen ∧ z.ausgeschlossenW = .nein)) := by
  unfold registrierung Zeichen.eintragbarW Zeichen.ausgeschlossenW Zeichen.eintragungsfaehigW
  generalize z.nichtHeilbarW = N
  generalize z.heilbarW = H
  cases z.unterscheidungsgeeignet <;> cases z.darstellbar <;> cases N <;> cases H <;> cases z.verkehrsdurchgesetzt <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.nicht]

/-- **Satz (Sicht und Ergebnis, `nein`):** `Zeichen.eintragbarW` ist `nein` genau dann, wenn `registrierung` `ausgeschlossen` ist. -/
theorem eintragbarW_nein_gdw (z : Zeichen) : z.eintragbarW = .nein ↔ registrierung z = .ausgeschlossen := by
  unfold registrierung Zeichen.eintragbarW Zeichen.ausgeschlossenW Zeichen.eintragungsfaehigW
  generalize z.nichtHeilbarW = N
  generalize z.heilbarW = H
  cases z.unterscheidungsgeeignet <;> cases z.darstellbar <;> cases N <;> cases H <;> cases z.verkehrsdurchgesetzt <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.nicht]

/-- **Satz (die Sicht ist nie gröber als das Ergebnis):** Ist `Zeichen.eintragbarW` offen, ist `registrierung` offen
    (`Registrierung.istOffen`). Wo das Ergebnis entschieden ist, ist also auch die Sicht entschieden. -/
theorem eintragbarW_offen_dann_istOffen (z : Zeichen) (h : z.eintragbarW = .offen) : (registrierung z).istOffen := by
  revert h
  unfold registrierung Zeichen.eintragbarW Zeichen.ausgeschlossenW Zeichen.eintragungsfaehigW
  generalize z.nichtHeilbarW = N
  generalize z.heilbarW = H
  cases z.unterscheidungsgeeignet <;> cases z.darstellbar <;> cases N <;> cases H <;> cases z.verkehrsdurchgesetzt <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.nicht,
      Registrierung.istOffen]

/-- **Satz (Monotonie, `Zeichen.eintragbarW`, Schnittstelle):** Entscheidet man Wertungen, verfeinert sich die Sicht. -/
theorem eintragbarW_monoton : Grundlagen.WertungSchnittstelle.Monoton Zeichen.eintragbarW :=
  fun _ _ h => Grundlagen.Wertung.Wertung.nicht_mono (ausgeschlossenW_mono h)

/-- Entscheidet alle neun Wertungen in Richtung `pos` für `Zeichen.eintragbarW`: die Eignung nach § 1 und die Verkehrsdurchsetzung in
    Richtung `pos`, alle Ausschlussgründe in die Gegenrichtung (sie stehen unter „nicht“). -/
def Zeichen.entscheide (pos : Bool) (z : Zeichen) : Zeichen :=
  { unterscheidungsgeeignet :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.unterscheidungsgeeignet (Grundlagen.Wertung.Wertung.ofBool pos)
    darstellbar :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.darstellbar (Grundlagen.Wertung.Wertung.ofBool pos)
    ohneUnterscheidungskraft :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.ohneUnterscheidungskraft (Grundlagen.Wertung.Wertung.ofBool (!pos))
    beschreibend :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.beschreibend (Grundlagen.Wertung.Wertung.ofBool (!pos))
    ueblich := Grundlagen.WertungSchnittstelle.entscheideWertung z.ueblich (Grundlagen.Wertung.Wertung.ofBool (!pos))
    sittenwidrig :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.sittenwidrig (Grundlagen.Wertung.Wertung.ofBool (!pos))
    taeuschend := Grundlagen.WertungSchnittstelle.entscheideWertung z.taeuschend (Grundlagen.Wertung.Wertung.ofBool (!pos))
    sonstigerAusschluss :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.sonstigerAusschluss (Grundlagen.Wertung.Wertung.ofBool (!pos))
    verkehrsdurchgesetzt :=
      Grundlagen.WertungSchnittstelle.entscheideWertung z.verkehrsdurchgesetzt (Grundlagen.Wertung.Wertung.ofBool pos) }

/-- `Zeichen.entscheide` verfeinert das Zeichen. -/
theorem Zeichen.entscheide_verfeinert (pos : Bool) (z : Zeichen) : z.Verfeinert (z.entscheide pos) :=
  ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩

/-- **Satz (read-once):** Das Entscheiden aller neun Wertungen in Richtung `pos` entscheidet `Zeichen.eintragbarW` in Richtung `pos`:
    Jede der neun Wertungen kommt in `Zeichen.eintragbarW` genau einmal vor. -/
theorem eintragbarW_entscheide (pos : Bool) (z : Zeichen) :
    (z.entscheide pos).eintragbarW =
      Grundlagen.WertungSchnittstelle.entscheideWertung z.eintragbarW (Grundlagen.Wertung.Wertung.ofBool pos) := by
  unfold Zeichen.eintragbarW Zeichen.ausgeschlossenW Zeichen.eintragungsfaehigW Zeichen.nichtHeilbarW Zeichen.heilbarW
    Zeichen.entscheide
  dsimp only
  simp only [Grundlagen.WertungSchnittstelle.entscheideWertung_und, Grundlagen.WertungSchnittstelle.entscheideWertung_oder,
    Grundlagen.WertungSchnittstelle.entscheideWertung_nicht, Bool.not_not]

/-- **Satz (Exaktheit, `Zeichen.eintragbarW`):** Ist die Sicht offen, gibt es zwei Verfeinerungen der neun Wertungen, die sie zu `ja`
    und zu `nein` entscheiden (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). -/
theorem eintragbarW_exakt : Grundlagen.WertungSchnittstelle.Exakt Zeichen.eintragbarW :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide Zeichen.entscheide Zeichen.entscheide_verfeinert eintragbarW_entscheide

/-- **Satz (Monotonie und Exaktheit, `Zeichen.eintragbarW`, Schnittstelle):** Die Sicht ist offen genau dann, wenn zwei Verfeinerungen
    der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem eintragbarW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Zeichen.eintragbarW ∧ Grundlagen.WertungSchnittstelle.Exakt Zeichen.eintragbarW :=
  ⟨eintragbarW_monoton, eintragbarW_exakt⟩

/-- **Satz (Vollständigkeit, `Zeichen.eintragbarW`, Schnittstelle):** Ist keine der neun Wertungen offen (`Entschieden` der Instanz
    `Verfeinerbar Zeichen`), ist die Sicht entschieden. Das hält auch das `Entschieden` der Instanz fest. (Review Paket F2.) -/
theorem eintragbarW_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig Zeichen.eintragbarW := by
  have hu : ∀ x y : Grundlagen.Wertung.Wertung, x ≠ .offen → y ≠ .offen → Grundlagen.Wertung.Wertung.und x y ≠ .offen := by
    intro x y; cases x <;> cases y <;> simp [Grundlagen.Wertung.Wertung.und]
  have ho : ∀ x y : Grundlagen.Wertung.Wertung, x ≠ .offen → y ≠ .offen → Grundlagen.Wertung.Wertung.oder x y ≠ .offen := by
    intro x y; cases x <;> cases y <;> simp [Grundlagen.Wertung.Wertung.oder]
  have hn : ∀ x : Grundlagen.Wertung.Wertung, x ≠ .offen → Grundlagen.Wertung.Wertung.nicht x ≠ .offen := by
    intro x; cases x <;> simp [Grundlagen.Wertung.Wertung.nicht]
  rintro ⟨a, b, c, d, e, f, g, h, i⟩ ⟨ha, hb, hc, hd, he, hf, hg, hh, hi⟩
  exact hn _ (ho _ _ (hn _ (hu _ _ ha hb)) (ho _ _ (ho _ _ hf (ho _ _ hg hh)) (hu _ _ (ho _ _ hc (ho _ _ hd he)) (hn _ hi))))

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Zeichen` (`eintragbarW_vollstaendig`). -/
example :
    let z : Zeichen := { unterscheidungsgeeignet := .ja, darstellbar := .ja,
                         ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein,
                         sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein,
                         verkehrsdurchgesetzt := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden z ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden z.eintragbarW := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ unterscheidungsgeeignet := .ja, darstellbar := .ja,
         ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein,
         sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein,
         verkehrsdurchgesetzt := .nein } : Zeichen) :=
    ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
  exact ⟨h, eintragbarW_vollstaendig _ h⟩

/-- **Beispiel (Sicht `Zeichen.eintragbarW`, jeder Ausgang):** Ohne Angaben (alles offen): `offen`, wie `registrierung`. Ein
    ausdrücklich unbedenkliches Zeichen: `ja`. Mit beschreibender Angabe und Verkehrsdurchsetzung: `ja`. Mit täuschender Angabe oder
    fehlender Darstellbarkeit: `nein`. Sind § 1 erfüllt, nicht heilbare Gründe verneint, die heilbaren Gründe offen und
    `verkehrsdurchgesetzt = ja`, ist `registrierung` `ausschlussgruendeOffen`, die Sicht aber `ja` (ein heilbarer Grund ist in jeder
    Verfeinerung geheilt). Ist die Verkehrsdurchsetzung `nein` (bei offenen heilbaren Gründen) oder offen (bei einem bejahten
    heilbaren Grund), bleibt es bei `offen`. -/
theorem eintragbarW_beispiele :
    let keinNichtHeilbar : Zeichen :=
      { unterscheidungsgeeignet := .ja, darstellbar := .ja,
        sittenwidrig := .nein, taeuschend := .nein, sonstigerAusschluss := .nein }
    ({} : Zeichen).eintragbarW = .offen ∧
    registrierung {} = .eintragungsfaehigkeitOffen ∧
    ({ keinNichtHeilbar with ohneUnterscheidungskraft := .nein, beschreibend := .nein, ueblich := .nein } : Zeichen).eintragbarW
      = .ja ∧
    ({ keinNichtHeilbar with beschreibend := .ja, verkehrsdurchgesetzt := .ja } : Zeichen).eintragbarW = .ja ∧
    ({ taeuschend := .ja } : Zeichen).eintragbarW = .nein ∧
    ({ unterscheidungsgeeignet := .ja, darstellbar := .nein } : Zeichen).eintragbarW = .nein ∧
    ({ keinNichtHeilbar with beschreibend := .ja, verkehrsdurchgesetzt := .nein } : Zeichen).eintragbarW = .nein ∧
    registrierung { keinNichtHeilbar with verkehrsdurchgesetzt := .ja } = .ausschlussgruendeOffen ∧
    ({ keinNichtHeilbar with verkehrsdurchgesetzt := .ja } : Zeichen).eintragbarW = .ja ∧
    registrierung { keinNichtHeilbar with beschreibend := .nein, ueblich := .nein, verkehrsdurchgesetzt := .ja } =
      .ausschlussgruendeOffen ∧
    ({ keinNichtHeilbar with beschreibend := .nein, ueblich := .nein, verkehrsdurchgesetzt := .ja } : Zeichen).eintragbarW = .ja ∧
    ({ keinNichtHeilbar with verkehrsdurchgesetzt := .nein } : Zeichen).eintragbarW = .offen ∧
    registrierung { keinNichtHeilbar with beschreibend := .ja } = .verkehrsdurchsetzungOffen ∧
    ({ keinNichtHeilbar with beschreibend := .ja } : Zeichen).eintragbarW = .offen := by
  decide

/-- § 2 Abs 1 und § 19 Abs 1 Satz 1: Das Markenrecht besteht erst mit der Eintragung.
    @key 10002180/p2/abs1
    @key 10002180/p19/abs1/satz1 -/
def markenrechtBesteht (eingetragen : Bool) : Bool := eingetragen

/-- § 19 Abs 1: Ende der Schutzdauer (in Monaten) nach `n` Verlängerungen: zehn Jahre ab dem Tag der
    Anmeldung, jede Verlängerung um weitere zehn Jahre, angeschlossen an das Ende der vorangegangenen
    Schutzdauer (der Tag der Erneuerung ist ohne Einfluss). -/
def schutzende (anmeldung n : Nat) : Nat := anmeldung + 120 * (n + 1)

/-- § 19 Abs 1: Die Schutzdauer läuft ab der Anmeldung, das Markenrecht besteht aber erst ab der
    Eintragung: Die Monate des Schutzes ab der Eintragung bis zum Ende der ersten Schutzdauer. -/
def restSchutz (anmeldung eintragung : Nat) : Nat := schutzende anmeldung 0 - eintragung

/-- Befund: Jede spätere Eintragung kürzt den verbleibenden Schutz der ersten Schutzdauer. -/
theorem spaetere_eintragung_kuerzerer_schutz (a e e' : Nat) (h : e ≤ e') :
    restSchutz a e' ≤ restSchutz a e := by
  unfold restSchutz schutzende
  omega

/-- Befund: Solange noch Schutz der ersten Schutzdauer übrig ist (Eintragung vor ihrem Ende), kürzt jeder
    weitere Monat bis zur Eintragung den Rest um genau einen Monat; danach bleibt er null. -/
theorem spaetere_eintragung_ein_monat_weniger (a e : Nat) (h : e < schutzende a 0) :
    restSchutz a (e + 1) + 1 = restSchutz a e := by
  unfold restSchutz schutzende at *
  omega

/-- Beispiel: Anmeldung im Monat 0 (Schutz bis Monat 120): Eintragung im Monat 10 lässt 110 Monate,
    im Monat 11 noch 109; ab Ende der ersten Schutzdauer ist der Rest null. -/
example : restSchutz 0 10 = 110 ∧ restSchutz 0 11 = 109 ∧ restSchutz 0 130 = 0 ∧
    restSchutz 0 140 = 0 := by decide

/-- Befund: Die neue Schutzdauer schließt an das Ende der vorangegangenen an. -/
theorem erneuerung_schliesst_an (a n : Nat) : schutzende a (n + 1) = schutzende a n + 120 := by
  unfold schutzende
  omega

/-- Eine Benutzung der Marke: Monat und ob sie erst nach Kenntnis vom möglichen Löschungsantrag
    vorbereitet wurde (§ 33a Abs 3). -/
structure Benutzung where
  /-- Monat der ernsthaften kennzeichenmäßigen Benutzung im Inland. -/
  monat : Nat
  /-- Die Vorbereitungen fanden erst statt, nachdem der Markeninhaber vom möglichen Löschungsantrag
      Kenntnis hatte (§ 33a Abs 3; Tatsachenparameter, Voreinstellung `false` = permissiv für den
      Markeninhaber). -/
  nachKenntnisVorbereitet : Bool := false
  deriving DecidableEq, Repr

/-- § 33a Abs 3: Eine Benutzung bleibt unberücksichtigt, wenn sie nach fünf Jahren ununterbrochener
    Nichtbenutzung (zuvor) innerhalb von drei Monaten vor dem Antrag erfolgt und erst nach Kenntnis
    vorbereitet wurde.
    @key 10002180/p33a/abs3 -/
def unberuecksichtigt (antrag : Nat) (alle : List Benutzung) (b : Benutzung) : Bool :=
  b.nachKenntnisVorbereitet && antrag ≤ b.monat + 3 &&
    !(alle.any fun c => c.monat < b.monat && b.monat ≤ c.monat + 60)

/-- § 33a Abs 1 (mit Abs 3): Die Benutzung zählt, wenn sie in den letzten fünf Jahren vor dem Antrag lag
    und nicht nach Abs 3 unberücksichtigt bleibt. Bei `nachKenntnisVorbereitet = false` (Voreinstellung)
    zählt die Benutzung auch in den drei Monaten vor dem Antrag (§ 33a Abs 3). -/
def zaehlt (antrag : Nat) (alle : List Benutzung) (b : Benutzung) : Bool :=
  antrag ≤ b.monat + 60 && b.monat ≤ antrag && !unberuecksichtigt antrag alle b

/-- § 33a Abs 1: Die Marke kann gelöscht werden, soweit sie innerhalb der letzten fünf Jahre vor dem
    Antrag nicht ernsthaft benutzt wurde, es sei denn, der Markeninhaber kann die Nichtbenutzung
    rechtfertigen (Parameter `gerechtfertigt`). Bei `nachKenntnisVorbereitet = false` (Voreinstellung)
    zählt die Benutzung auch in den drei Monaten vor dem Antrag (§ 33a Abs 3).
    @key 10002180/p33a/abs1 -/
def loeschbarWegenNichtbenutzung (antrag : Nat) (benutzungen : List Benutzung)
    (gerechtfertigt : Bool) : Bool :=
  !gerechtfertigt && !(benutzungen.any (zaehlt antrag benutzungen))

/-- § 34: Löschung wegen Bösgläubigkeit bei der Anmeldung (Parameter).
    @key 10002180/p34/t1 -/
def loeschbarWegenBoesglaeubigkeit (boesglaeubig : Bool) : Bool := boesglaeubig

/-- Hilfssatz: Kommt eine weitere Benutzung hinzu, zählt jede Benutzung, die vorher zählte, weiter
    (die Ausnahme des § 33a Abs 3 greift nur ohne frühere Benutzung). -/
theorem zaehlt_mono (antrag : Nat) (c : Benutzung) (l : List Benutzung) (x : Benutzung)
    (h : zaehlt antrag l x = true) : zaehlt antrag (c :: l) x = true := by
  simp only [zaehlt, unberuecksichtigt, List.any_cons, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨h1, h2⟩, ?_⟩
  cases hb : x.nachKenntnisVorbereitet && decide (antrag ≤ x.monat + 3) <;> simp_all

/-- Befund: Eine zusätzliche Benutzung macht die Löschung wegen Nichtbenutzung nie wahrscheinlicher:
    ist die Marke trotz der zusätzlichen Benutzung löschbar, war sie es auch ohne sie. -/
theorem zusaetzliche_benutzung_nie_schlechter (antrag : Nat) (c : Benutzung) (l : List Benutzung)
    (g : Bool) (h : loeschbarWegenNichtbenutzung antrag (c :: l) g = true) :
    loeschbarWegenNichtbenutzung antrag l g = true := by
  unfold loeschbarWegenNichtbenutzung at h ⊢
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  rw [List.any_cons, Bool.or_eq_false_iff] at h2
  rw [Bool.eq_false_iff] at h2 ⊢
  intro hany
  obtain ⟨x, hx, hz⟩ := List.any_eq_true.mp hany
  have h3 : l.any (zaehlt antrag (c :: l)) = true :=
    List.any_eq_true.mpr ⟨x, hx, zaehlt_mono antrag c l x hz⟩
  rw [h2.2] at h3
  exact Bool.noConfusion h3

/-- Befund: Ohne jede Benutzung ist die Marke löschbar (außer die Nichtbenutzung ist gerechtfertigt);
    eine Benutzung im Jahr vor dem Antrag verhindert die Löschung. -/
theorem benutzung_verhindert_loeschung :
    loeschbarWegenNichtbenutzung 100 [] false = true ∧
    loeschbarWegenNichtbenutzung 100 [] true = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨90, false⟩] false = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨30, false⟩] false = true ∧
    loeschbarWegenNichtbenutzung 100 [⟨40, false⟩] false = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨99, true⟩] false = true ∧
    loeschbarWegenNichtbenutzung 100 [⟨99, true⟩, ⟨50, false⟩] false = false := by
  decide

/-- Befund: Die Beweislast für die Benutzung trägt der Markeninhaber (§ 33a Abs 5; OGH RS0123518):
    behauptet der Beklagte das Erlöschen wegen Nichtbenutzung und beweist der Inhaber die Benutzung
    nicht, gilt der Löschungstatbestand.
    @key 10002180/p33a/abs5 -/
def loeschungstatbestandGilt (beklagterBehauptetNichtbenutzung inhaberBeweistBenutzung : Bool) : Bool :=
  beklagterBehauptetNichtbenutzung && !inhaberBeweistBenutzung

theorem benutzung_unbewiesen :
    loeschungstatbestandGilt true false = true ∧ loeschungstatbestandGilt true true = false ∧
    loeschungstatbestandGilt false false = false := by
  decide

/-- § 58 Abs 1: Der Inhaber der älteren Marke kann sich der Benutzung der jüngeren (für die benutzten
    Waren oder Dienstleistungen) nicht mehr widersetzen, wenn er sie fünf aufeinanderfolgende Jahre
    (60 Monate) in Kenntnis geduldet hat, es sei denn, die Anmeldung der jüngeren Marke war
    bösgläubig.
    @key 10002180/p58/abs1/satz1 -/
def kannSichWidersetzen (duldungsMonate : Nat) (inKenntnis boesglaeubigeAnmeldung : Bool) : Bool :=
  !(60 ≤ duldungsMonate && inKenntnis) || boesglaeubigeAnmeldung

/-- Befund: Nach fünf Jahren Duldung in Kenntnis ist das Widersetzen verwirkt (außer bei
    Bösgläubigkeit); weniger Duldung oder Unkenntnis schadet nicht. -/
theorem verwirkung_fuenf_jahre :
    kannSichWidersetzen 60 true false = false ∧ kannSichWidersetzen 59 true false = true ∧
    kannSichWidersetzen 60 false false = true ∧ kannSichWidersetzen 60 true true = true := by
  decide

end AustrianLawLean.MarkSchG.Schutz
