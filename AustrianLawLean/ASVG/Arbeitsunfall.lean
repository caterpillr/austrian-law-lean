import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitsunfall, Wegunfall, gleichgestellte Unfälle, Berufskrankheit (§§ 175, 176, 177 ASVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ASVG (Gesetzesnummer 10008147):
§ 175 (`NOR40264390`), § 176 (`NOR40264349`), § 177 (`NOR40260727`). Die Ergänzungen zu § 175 (nahe Angehörige, Unterkunft, Alkohol,
Unterbrechung) sind am 30. Dezember 2026 gelesen. Eine Abfrage mit `--datum
2027-07-01` liefert für § 175 dieselbe Dokumentnummer; eine künftige Fassung ist nicht bekannt.

Zitate:
* **§ 175 Abs 1 ASVG:** „Arbeitsunfälle sind Unfälle, die sich im örtlichen, zeitlichen und
  ursächlichen Zusammenhang mit der die Versicherung begründenden Beschäftigung ereignen.“
* **§ 175 Abs 1a ASVG** (Satz 1): „Arbeitsunfälle sind auch Unfälle, die sich im zeitlichen und
  ursächlichen Zusammenhang mit der die Versicherung begründenden Beschäftigung bei Telearbeit im
  engeren Sinn oder bei Telearbeit im weiteren Sinn ereignen.“
* **§ 175 Abs 1a Z 1 lit a und c ASVG:** „Als Örtlichkeiten von Telearbeit im engeren Sinn gelten:
  a) eine Wohnung, an der ein Haupt- oder Nebenwohnsitz des/der Versicherten besteht (Homeoffice),
  […] c) Räumlichkeiten eines Coworking-Spaces; […]“ (lit b: Wohnung naher Angehöriger). „Wohnungen
  und Räumlichkeiten nach lit. b und c gelten nur als Örtlichkeiten von Telearbeit im engeren Sinn,
  sofern sich diese in der Nähe zur Wohnung nach lit. a oder Arbeitsstätte befinden oder die
  Entfernung von der Wohnung nach lit. a zu Wohnungen und Räumlichkeiten nach lit. b und c dem sonst
  üblichen Arbeitsweg entspricht.“
* **§ 175 Abs 1a Z 2 ASVG:** „Als Örtlichkeiten von Telearbeit im weiteren Sinn gelten alle von der
  Z 1 verschiedenen Örtlichkeiten, an denen Telearbeit ausgeübt wird und die vom/von der Versicherten
  selbst gewählt werden.“
* **§ 175 Abs 1b ASVG:** „Örtlichkeiten im Sinne des Abs. 1a Z 1 gelten für den Anwendungsbereich
  dieses Bundesgesetzes als Arbeitsstätte im Sinne des Abs. 2 Z 1 und 2 sowie 5 bis 10. Für
  Örtlichkeiten im Sinne des Abs. 1a Z 2 ist Abs. 2 nicht anzuwenden.“
* **§ 175 Abs 2 Z 1 ASVG:** „Arbeitsunfälle sind auch Unfälle, die sich ereignen: 1. auf einem mit
  der Beschäftigung nach Abs. 1 zusammenhängenden Weg zur oder von der Arbeits- oder
  Ausbildungsstätte; […]“
* **§ 175 Abs 2 Z 10 ASVG:** „auf einem Weg eines (einer) Versicherten zur oder von der Arbeits- oder
  Ausbildungsstätte (Z 1) mit dem Zweck, ein Kind zu einer Kinderbetreuungseinrichtung, zur
  Tagesbetreuung, in fremde Obhut oder zu einer Schule zu bringen oder von dort abzuholen, sofern
  ihm/ihr für das Kind eine Aufsichtspflicht zukommt.“
* **§ 175 Abs 6 ASVG:** „Verbotswidriges Handeln schließt die Annahme eines Arbeitsunfalles nicht
  aus.“
* **§ 176 Abs 1 Z 1 ASVG** (Anfang): „Den Arbeitsunfällen sind Unfälle gleichgestellt, die sich bei
  nachstehenden Tätigkeiten ereignen: 1. als Teilnehmer der Betriebs(Gruppen-, Betriebshaupt)versammlung
  sowie der Jugendversammlung oder als Mitglied des Betriebsrates […]“
* **§ 176 Abs 1 Z 2 ASVG** (Auszug): „bei der Rettung eines Menschen aus tatsächlicher oder
  vermuteter Lebensgefahr oder dem Versuch einer solchen Rettung, […] bei der Blutspende oder der
  Organspende nach dem OTPG […], in allen diesen Fällen jedoch nur, wenn der Unglücksfall nicht
  durch den Retter/die Retterin vorsätzlich herbeigeführt wurde und wenn nicht nach anderen
  unfallversicherungs- oder unfallfürsorgerechtlichen Bestimmungen ein Leistungsanspruch besteht;“
* **§ 177 Abs 1 ASVG:** „Als Berufskrankheiten gelten die in der Anlage 1 zu diesem Bundesgesetz
  bezeichneten Krankheiten unter den dort angeführten Voraussetzungen, wenn sie durch Ausübung der die
  Versicherung begründenden Beschäftigung in einem in Spalte 3 der Anlage bezeichneten Unternehmen
  verursacht sind.“
* **§ 177 Abs 2 ASVG:** „Eine Krankheit, die ihrer Art nach nicht in Anlage 1 zu diesem Bundesgesetz
  enthalten ist, gilt im Einzelfall als Berufskrankheit, wenn der Träger der Unfallversicherung auf
  Grund gesicherter wissenschaftlicher Erkenntnisse feststellt, daß diese Krankheit ausschließlich
  oder überwiegend durch die Verwendung schädigender Stoffe oder Strahlen bei einer vom Versicherten
  ausgeübten Beschäftigung entstanden ist; diese Feststellung bedarf zu ihrer Wirksamkeit der
  Zustimmung des Bundesministers für soziale Verwaltung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ASVG §175 …" --gericht Justiz --text` (§ 175, § 175 Abs 2 Z 1, Abs 2 Z 10).
Als Rechtssatz-Inhalt wird nur der Wortlaut des Rechtssatzes wiedergegeben; was darüber hinausgeht,
ist als Anwendung gekennzeichnet.
* **RS0084229 (OGH):** »Ein Arbeitsunfall liegt nur dann vor, wenn sich der Unfall im örtlichen,
  zeitlichen und ursächlichen Zusammenhang mit der die Versicherung begründenden Beschäftigung
  ereignet hat. Der örtliche Zusammenhang allein […] genügt nicht.« Umgesetzt in `arbeitsunfall`.
* **RS0084838 (OGH):** »Grundsätzlich ist nur der direkte Weg zur oder von der Arbeitsstätte nach
  § 175 Abs 2 Z 1 ASVG versichert. Das wird in der Regel die streckenmäßig oder zeitlich kürzeste
  Verbindung […] sein, wobei der Versicherte zwischen diesbezüglich im wesentlichen gleichen
  Verbindungen frei wählen kann.« Umgesetzt als `Wegstueck.arbeitsweg`.
* **RS0114906 (OGH):** »Der Rückweg von einer eigenwirtschaftlichen Tätigkeit zur Arbeitsstätte ist
  ebensowenig geschützt wie der Hinweg. Beide Wege sind als Einheit zu betrachten.« Umgesetzt als
  `Wegstueck.eigenwirtschaftlich` (Hin- und Rückweg zum privaten Ziel).
* **RS0084858 (OGH):** Dient der Weg sowohl der versicherten Tätigkeit als auch eigenwirtschaftlichen Interessen, hängt der Schutz davon ab, ob sich der Weg »eindeutig in den verschiedenen Zwecken dienende Abschnitte teilen lässt«; dann ist ein Unfall auf dem privaten Wegstück kein Arbeitsunfall; »Ist eine eindeutige Aufteilung des Weges nicht möglich, dann besteht der innere
  Zusammenhang mit der versicherten Tätigkeit auf dem gesamten Weg«. Umgesetzt als
  `Wegstueck.eigenwirtschaftlich` und `Wegstueck.gemischtNichtTrennbar`.
* **RS0124749 (OGH):** Der Versicherungsschutz entfällt nicht, wenn eine private Besorgung »vor allem hinsichtlich ihrer Dauer und Art nach natürlicher Betrachtungsweise in die geschützte Tätigkeit ‚eingeschoben‘ ist und diese nur geringfügig unterbricht« (»quasi im Vorübergehen« und „ganz nebenher“). Umgesetzt als `Wegstueck.geringfuegigeUnterbrechung`; ob die Unterbrechung geringfügig ist, ist »nur einzelfallbezogen« zu beurteilen und daher Eingabe des Aufrufers.
* **RS0084866 (OGH):** »Liegen die Wohnung des Versicherten und seine Arbeitsstätte im selben
  Gebäude, so ist ein Arbeitsweg im Sinne des § 175 Abs 2 Z1 ASVG begrifflich nicht möglich.«
  Umgesetzt als Feld `wohnungImArbeitsgebaeude`.
* **RS0085020 (OGH):** »Der Weg zur Kinderbetreuung oder Schule muß ähnlich des Weges zur oder von
  der Arbeit erfolgen, (dh daß die Begleitperson dann weiter zu ihrer Arbeitsstätte (Ausbildungsstätte)
  geht oder fährt oder von dort kommt), um unter Versicherungsschutz zu stehen.« Umgesetzt als Feld
  `teilDesArbeitswegs`.
* **RS0085024 (OGH):** Wer vor dem geplanten Arbeitsantritt den Sohn vom Kindergarten abholt, um ihn
  in der Wohnung von der Großmutter betreuen zu lassen, hat auf dem Weg vom Kindergarten zur Wohnung
  einen Arbeitsunfall nach § 175 Abs 2 Z 10. Beispiel in `kinderWeg_kindergarten`.
* **RS0133633 (OGH):** Bei dienstlicher Tätigkeit in den eigenen Wohnräumlichkeiten ist »entscheidendes Kriterium«, »ob die objektivierte Handlungstendenz des Versicherten ausschließlich
  in Richtung einer dienstlichen Tätigkeit gerichtet ist«. Umgesetzt in `telearbeitUnfall`
  (Anwendung auf Abs 1a; der Rechtssatz nennt Abs 1a nicht ausdrücklich).
* **RS0084271 (OGH):** Bei gemischten Tätigkeiten besteht Schutz, wenn die Verrichtung »dazu bestimmt
  war, auch betrieblichen Interessen wesentlich zu dienen«; dienen im Wesentlichen allein private
  Interessen, ist es kein Arbeitsunfall. Umgesetzt in `ursaechlichGemischt`.

Am 30. Dezember 2026 abgefragt (OGH, Suchworte), Rechtssätze im Wortlaut gelesen:
* **RS0084617 (OGH):** »Alkoholisierung allein führt noch nicht zwingend zum Ausschuss des Versicherungsschutzes.« Ein Anspruch ist zu
  verneinen, wenn die Alkoholisierung die rechtlich erhebliche Ursache des Versicherungsfalles war; war der Zusammenhang rein zufällig,
  geht der Schutz auch bei schwerer Alkoholisierung nicht verloren. Umgesetzt in `alkoholStehtNichtEntgegen`.
* **RS0083967 (OGH):** »Während einer privaten Verrichtungen dienenden erheblichen Unterbrechung des Weges besteht kein
  Versicherungsschutz.« Danach ist er grundsätzlich wieder gegeben, außer aus Dauer und Art ergibt sich eine endgültige Lösung (ebenso
  RS0084717, RS0084004). Umgesetzt in `unterbrechungStehtNichtEntgegen`.

## Spannungen

### Gemischte Wege: Die Materialien sagen „betriebliches Interesse überwiegt“, der Rechtssatz „wesentlich auch“
**Art:** Materialien

**Wortlaut:** § 175 Abs 2 Z 1 ASVG nennt gemischte Wege nicht; er schützt Unfälle „auf einem mit der Beschäftigung nach Abs. 1 zusammenhängenden Weg zur oder von der Arbeits- oder Ausbildungsstätte“ (`NOR40264390`). Der Maßstab für Wege mit betrieblichem und privatem Zweck steht nur in Rechtsprechung und Materialien.

**Materialien:** ErläutRV 2597 BlgNR XXVII. GP (Telearbeitsgesetz, Regierungsvorlage, Erläuterungen „Zu § 175 Abs. 1b ASVG, § 90 Abs. 1b B-KUVG“, https://www.parlament.gv.at/dokument/XXVII/I/2597/fname_1634067.pdf): „Dieser folgt der bestehenden Systematik der Risikoverteilung beim Wegeschutz, nach welcher gemischte Wege (d.h. sowohl betrieblich als auch eigenwirtschaftlich bedingte Wege) geschützt sind, wenn das betriebliche Interesse überwiegt.“

**Rechtsprechung:** OGH RS0084858 (Rechtssatz, erste Entscheidung 10 ObS 374/89 vom 19. 12. 1989, jüngste 10 ObS 54/23y, Entscheidungsdatum 24. 7. 2023, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJR_19891219_OGH0002_010OBS00374_8900000_002): „Ist eine eindeutige Aufteilung des Weges nicht möglich, dann besteht der innere Zusammenhang mit der versicherten Tätigkeit auf dem gesamten Weg, der zwar nicht ausschließlich, aber doch wesentlich auch der versicherten Tätigkeit zu dienen bestimmt war.“ Ein „Überwiegen“ verlangt der Rechtssatz nicht.

**Modell:** Das Modell folgt dem Rechtssatz (`Wegstueck.gemischtNichtTrennbar`: nicht trennbar und wesentlich auch betrieblich, `wegGeschuetzt` bejaht den Weg). Nach den Materialien käme es auf das Überwiegen an. Der Unterschied am Beispiel: `gemischt_rechtssatz_ne_materialien` (wesentlich auch betrieblich, aber nicht überwiegend: `gemischtRechtssatz` schützt, `gemischtMaterialien` nicht). Ob „wesentlich auch“ im Einzelfall schon „überwiegt“, sagt weder der Rechtssatz noch die Erläuterung; beides sind Eingaben des Aufrufers.

## Befunde

* **Nur alle drei zusammen (`arbeitsunfall_gdw`, `ort_allein_genuegt_nicht`):** Der Arbeitsunfall
  nach Abs 1 verlangt örtlichen, zeitlichen und ursächlichen Zusammenhang gleichzeitig; ein
  einzelner Zusammenhang reicht nie.
* **Verbotswidrig ist egal (`verbotswidrig_egal`):** Ob der Versicherte verbotswidrig handelte,
  ändert das Ergebnis der Wegprüfung nicht (Abs 6, nur für diese Prüfung; ob die Verbotswidrigkeit
  den ursächlichen Zusammenhang aufhebt, ist eine Tatfrage, die das Modell nicht entscheidet).
* **Privates Wegstück ohne Schutz (`privates_wegstueck_ungeschuetzt`):** Auf einem eindeutig
  abtrennbaren privaten Wegstück (Einkauf, Umweg zu einem privaten Ziel) gibt es keinen Schutz,
  auf der geringfügig unterbrochenen oder nicht trennbaren Strecke bleibt er.
* **Kinderwege (`kinderWeg_ohne_aufsicht`, `kinderWeg_kindergarten`):** Z 10 schützt nur, wenn dem
  Versicherten für das Kind eine Aufsichtspflicht zukommt und der Weg Teil des Arbeitswegs ist.
* **Telearbeit (`weites_telearbeit_ohne_wegschutz`, `telearbeit_eng_wie_arbeitsstaette`,
  `telearbeit_weit_kein_wegschutz`, `telearbeit_wohnung_wegschutz`):** Bei Telearbeit im engeren Sinn
  gelten Wohnung und Coworking-Space als Arbeitsstätte, bei Telearbeit im weiteren Sinn ist Abs 2
  nicht anzuwenden. `wegGeschuetztTelearbeit` verknüpft das mit der Wegprüfung. Dass Z 10 für den
  Kindergartenweg vom Homeoffice gilt, folgt aus dem Wortlaut: Abs 1b erklärt die Örtlichkeiten nach Abs 1a Z 1 (lit a:
  Wohnung mit Haupt- oder Nebenwohnsitz, „Homeoffice“) ausdrücklich zur Arbeitsstätte „im Sinne des Abs. 2 Z
  1 und 2 sowie 5 bis 10“, also auch der Z 10 (Weg „zur oder von der Arbeits- oder Ausbildungsstätte (Z 1)“, um
  ein Kind zu einer Kinderbetreuungseinrichtung zu bringen oder abzuholen, bei Aufsichtspflicht). Die
  ErläutRV 2597 BlgNR XXVII. GP (zu § 175 Abs. 1b ASVG) sagen: „Der Wegeschutz im Zusammenhang mit der
  Arbeitsausübung in Form von Telearbeit wird – wie bisher im Zusammenhang mit Homeoffice – in § 175 Abs. 1b
  ASVG […] geregelt. Dieser folgt der bestehenden Systematik der Risikoverteilung beim Wegeschutz, nach
  welcher gemischte Wege (d.h. sowohl betrieblich als auch eigenwirtschaftlich bedingte Wege) geschützt sind,
  wenn das betriebliche Interesse überwiegt.“ und erwähnen den Wegeschutz bei Telearbeit mit der Z 10
  („Kinderbetreuungswegen im Zusammenhang mit Arbeitswegen (vgl. § 175 Abs. 2 Z 10 ASVG)“, dort im
  Zusammenhang mit dem NVG 2020). Rechtsprechung zu Abs 1b wurde nicht gefunden. Abs 1b sagt zu RS0084866
  (Wohnung und Arbeitsstätte im selben Gebäude: kein Arbeitsweg) nichts. Das Modell liest ihn so (Lesart),
  dass RS0084866 bei Telearbeit im engeren Sinn nicht angewendet wird; sonst liefe Z 10 für Wege vom
  Homeoffice zum Kindergarten leer. Die zwei Maßstäbe der Handlungstendenz (Telearbeit:
  „ausschließlich dienstlich“, RS0133633; gemischte Tätigkeit im Betrieb: „wesentlich“, RS0084271)
  folgen den jeweiligen Rechtssätzen.
* **Abweichung bei gemischten Wegen (`gemischtNichtTrennbar`):** Die ErläutRV 2597 BlgNR XXVII. GP sagen
  „betriebliches Interesse überwiegt“. Das Modell folgt dem Rechtssatz RS0084858: Der Weg, der „zwar nicht
  ausschließlich, aber doch wesentlich auch der versicherten Tätigkeit zu dienen bestimmt war“, ist auf dem
  gesamten Weg geschützt, wenn er sich nicht eindeutig aufteilen lässt.
* **Rettung (`rettung_nur_ohne_vorsatz_und_anspruch`):** Die Gleichstellung nach § 176 Abs 1 Z 2
  entfällt bei vorsätzlicher Herbeiführung des Unglücksfalls und bei Leistungsanspruch nach anderen
  Bestimmungen.

**Annahmen:** Die Einordnung eines Wegstücks (direkter Weg, geringfügige Unterbrechung, trennbar
oder nicht) und die Frage, ob ein Zusammenhang besteht, sind unbestimmte Rechtsbegriffe und Eingabe
des Aufrufers; das Modell ordnet nicht selbst zu. Es gilt für Beschäftigte, die auf Grund der
Beschäftigung unfallversichert sind (Dienstnehmer nach § 4 Abs 1 Z 1 ASVG, auch geringfügig
Beschäftigte als Teilversicherte nach § 7 Z 3 lit a; siehe `ASVG/Pflichtversicherung.lean`), nicht für
Schüler und Studierende (§ 175 Abs 4 und 5).

## Nicht modelliert

* § 175 Abs 3 (Land- und Forstwirtschaft), Abs 4 und 5 (Schüler, Studierende, Kinder). Alle Fälle des § 176 rechnet
  `ASVG/Gleichgestellt176.lean`.
* @nicht-modelliert 10008147/p175/abs3/satz1: Zusatzfälle für land- und forstwirtschaftliche Betriebe; Versicherte dieser Betriebe
  sind vor allem nach dem BSVG versichert.
* @nicht-modelliert 10008147/p175/abs3/z1: wie Abs 3 Satz 1.
* @nicht-modelliert 10008147/p175/abs3/z2: wie Abs 3 Satz 1.
* @nicht-modelliert 10008147/p175/abs3/z4: wie Abs 3 Satz 1.
* @nicht-modelliert 10008147/p175/abs5/satz1: Schüler und Studierende; eigene Unfallversicherung nach § 8 Abs 1 Z 3 lit h und i.
* @nicht-modelliert 10008147/p175/abs5/z1: wie Abs 5 Satz 1.
* @nicht-modelliert 10008147/p175/abs5/z2: wie Abs 5 Satz 1.
* @nicht-modelliert 10008147/p175/abs5/z3: wie Abs 5 Satz 1.
* @nicht-modelliert 10008147/p175/abs4: Arbeitsunfälle von Schülern, Studierenden und Kindergartenkindern; eigene Unfallversicherung nach § 8 Abs 1 Z 3 lit h, i und l.
* @nicht-modelliert 10008147/p177/abs3: Berufskrankheiten von Schülern und Kindern; die Gruppe ist hier nicht modelliert.
* Die Anlage 1 zu § 177 (Liste der Berufskrankheiten): Sie ist Parameter (`inAnlage1`); ebenso die
  Feststellung nach § 177 Abs 2 und die Zustimmung des Ministers. § 177 Abs 3 (Schüler,
  Kinder).
* Beweislast, Unfallanzeige, Zuständigkeit (AUVA), Leistungen der Unfallversicherung außer der
  Versehrtenrente (siehe `ASVG/Versehrtenrente.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 175, 176, 177 ASVG, OGH RS0084229, RS0084838, RS0084858, RS0124749, RS0085020, RS0133633 | `arbeitsunfall_gdw`, `privates_wegstueck_ungeschuetzt`, `kinderWeg_ohne_aufsicht`, `verbotswidrig_egal`

namespace AustrianLawLean.ASVG.Arbeitsunfall

/-! ## Arbeitsunfall (§ 175 Abs 1, 1a, 1b) -/

/-- § 175 Abs 1: Arbeitsunfall nur bei örtlichem, zeitlichem und ursächlichem Zusammenhang mit der
    die Versicherung begründenden Beschäftigung (alle drei zugleich).
    @key 10008147/p175/abs1 -/
def arbeitsunfall (oertlich zeitlich ursaechlich : Bool) : Bool :=
  oertlich && zeitlich && ursaechlich

/-- RS0084271 (Anwendung auf § 175 Abs 1): Bei gemischter Tätigkeit ist der Zusammenhang
    ursächlich, wenn die Verrichtung auch betrieblichen Interessen wesentlich dienen sollte; nur
    private Interessen (betriebliche bloß Nebenzweck) genügen nicht. -/
def ursaechlichGemischt (dientAuchBetrieblichWesentlich : Bool) : Bool :=
  dientAuchBetrieblichWesentlich

/-- § 175 Abs 1a Z 1 lit a: Homeoffice ist eine Wohnung mit Haupt- oder Nebenwohnsitz der versicherten Person.
    @key 10008147/p175/abs1a/z1/lita -/
def istHomeoffice (hauptwohnsitz nebenwohnsitz : Bool) : Bool := hauptwohnsitz || nebenwohnsitz

/-- Verhältnis zur Person, in deren Wohnung gearbeitet wird (§ 175 Abs 1a Z 1 lit b). -/
inductive Angehoerigkeit where
  /-- Verwandtschaft; `parentel`: 1, 2, 3 usw. -/
  | verwandt (parentel : Nat)
  | ehegatteOderEingetragenerPartner
  | schwiegerWahlStiefeltern
  | lebensgefaehrte
  | elternOderKindDesLebensgefaehrten
  | schwiegerWahlStiefkind
  | sonstige
  deriving DecidableEq, Repr

/-- § 175 Abs 1a Z 1 lit b: nahe Angehörige.
    @key 10008147/p175/abs1a/z1/litb -/
def naheAngehoerige : Angehoerigkeit → Bool
  | .verwandt n => decide (1 ≤ n) && decide (n ≤ 3)
  | .sonstige => false
  | _ => true

/-- § 175 Abs 1a Z 1 lit c: Coworking-Space heißt organisatorisch eingerichtete, von der versicherten Person angemietete Büroräume.
    @key 10008147/p175/abs1a/z1/litc -/
def istCoworking (organisatorischEingerichtet vonVersichertemAngemietet : Bool) : Bool :=
  organisatorischEingerichtet && vonVersichertemAngemietet

/-- Ort der Telearbeit (§ 175 Abs 1a Z 1 und 2). -/
inductive Telearbeitsort where
  /-- Z 1 lit a: Wohnung mit Haupt- oder Nebenwohnsitz (Homeoffice). -/
  | eigeneWohnung
  /-- Z 1 lit b: Wohnung eines nahen Angehörigen. -/
  | wohnungAngehoeriger
  /-- Z 1 lit c: Coworking-Space. -/
  | coworking
  /-- Z 2: sonst selbst gewählter Ort (Telearbeit im weiteren Sinn). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 175 Abs 1a Z 1 letzter Satz: Ort ist Telearbeit im engeren Sinn. Wohnung des Angehörigen und
    Coworking-Space nur, wenn sie in der Nähe der Wohnung oder Arbeitsstätte liegen oder die
    Entfernung dem üblichen Arbeitsweg entspricht (`naheOderUeblich`). Sonst ist der Ort Telearbeit
    im weiteren Sinn.
    @key 10008147/p175/abs1a/z1/satz1
    @key 10008147/p175/abs1a/z1/s1
    @key 10008147/p175/abs1a/z2 -/
def engerenSinn (o : Telearbeitsort) (naheOderUeblich : Bool) : Bool :=
  match o with
  | .eigeneWohnung => true
  | .wohnungAngehoeriger => naheOderUeblich
  | .coworking => naheOderUeblich
  | .sonstiger => false

/-- § 175 Abs 1a: Unfall bei Telearbeit (eng oder weit) braucht zeitlichen und ursächlichen
    Zusammenhang; ein örtlicher entfällt. Ursächlich heißt nach RS0133633, dass die objektivierte
    Handlungstendenz ausschließlich dienstlich war (`nurDienstlich`).
    @key 10008147/p175/abs1a/satz1 -/
def telearbeitUnfall (zeitlich nurDienstlich : Bool) : Bool :=
  zeitlich && nurDienstlich

/-- § 175 Abs 1b: Die Wegregeln des Abs 2 Z 1, 2 und 5 bis 10 gelten nur, wenn der Ort Telearbeit im
    engeren Sinn ist (er gilt dann als Arbeitsstätte); bei Telearbeit im weiteren Sinn ist Abs 2
    nicht anzuwenden.
    @key 10008147/p175/abs1b/satz1
    @key 10008147/p175/abs1b/satz2 -/
def wegregelnBeiTelearbeit (o : Telearbeitsort) (naheOderUeblich : Bool) : Bool :=
  engerenSinn o naheOderUeblich

/-! ## Wegunfall (§ 175 Abs 2 Z 1 und Z 10, Abs 6) -/

/-- Art des Wegstücks, auf dem sich der Unfall ereignete (Einordnung durch den Aufrufer). -/
inductive Wegstueck where
  /-- Direkter Weg oder im Wesentlichen gleichwertige Verbindung (RS0084838). -/
  | arbeitsweg
  /-- Weg zum Bringen oder Abholen eines Kindes nach Z 10. -/
  | kinderbringen
  /-- Eindeutig abtrennbares eigenwirtschaftliches Wegstück, etwa Einkauf oder Umweg zu einem
      privaten Ziel samt Rückweg (RS0084858, RS0114906). -/
  | eigenwirtschaftlich
  /-- Weg dient auch privaten Zwecken, lässt sich aber nicht eindeutig aufteilen und dient wesentlich auch
      der versicherten Tätigkeit (RS0084858: „zwar nicht ausschließlich, aber doch wesentlich auch“). Die
      ErläutRV 2597 BlgNR XXVII. GP sagen „betriebliches Interesse überwiegt“; das Modell folgt dem
      Rechtssatz. -/
  | gemischtNichtTrennbar
  /-- Private Besorgung nur geringfügig eingeschoben, „quasi im Vorübergehen“ (RS0124749). -/
  | geringfuegigeUnterbrechung
  deriving DecidableEq, Repr

/-- Sachverhalt eines Unfalls auf einem Weg. -/
structure Weg where
  /-- Der Verletzte ist aufgrund einer Beschäftigung versichert (§ 175 Abs 1). -/
  versichert : Bool := true
  /-- Wegstück, auf dem sich der Unfall ereignete. -/
  stueck : Wegstueck
  /-- Ausgangs- oder Zielpunkt des Weges ist die Arbeitsstätte; bei Z 10 ist der Weg Teil des Weges
      zur oder von der Arbeit (RS0084884, RS0085020). -/
  teilDesArbeitswegs : Bool := true
  /-- Wohnung und Arbeitsstätte liegen im selben Gebäude (RS0084866: kein Arbeitsweg möglich). -/
  wohnungImArbeitsgebaeude : Bool := false
  /-- Z 10: Dem Versicherten kommt für das Kind eine Aufsichtspflicht zu. -/
  aufsichtspflicht : Bool := false
  /-- Der Versicherte handelte verbotswidrig (§ 175 Abs 6; ohne Einfluss auf die Prüfung). -/
  verbotswidrig : Bool := false
  deriving DecidableEq, Repr

/-- § 175 Abs 2 Z 1 und Z 10: Der Unfall auf dem Weg ist ein Arbeitsunfall, wenn der Verletzte
    versichert ist, der Weg Teil des Arbeitswegs ist (Arbeitsstätte als Ausgangs- oder Zielpunkt),
    Wohnung und Arbeitsstätte nicht im selben Gebäude liegen und das Wegstück geschützt ist: direkter
    Weg, nicht trennbar gemischter Weg und geringfügige Unterbrechung ja; abtrennbares privates
    Wegstück nein; Kinderweg nur mit Aufsichtspflicht (Z 10). `verbotswidrig` bleibt unbeachtet
    (Abs 6).
    @key 10008147/p175/abs2/z1
    @key 10008147/p175/abs2/z10
    @key 10008147/p175/abs6 -/
def wegGeschuetzt (w : Weg) : Bool :=
  w.versichert && w.teilDesArbeitswegs && !w.wohnungImArbeitsgebaeude &&
  match w.stueck with
  | .arbeitsweg => true
  | .kinderbringen => w.aufsichtspflicht
  | .gemischtNichtTrennbar => true
  | .geringfuegigeUnterbrechung => true
  | .eigenwirtschaftlich => false

/-- Ein nicht eindeutig aufteilbarer Weg, der auch privaten Zwecken dient (Eingaben des Aufrufers). -/
structure GemischterWeg where
  /-- Der Weg lässt sich nicht eindeutig in betriebliche und private Abschnitte teilen (RS0084858). -/
  nichtTrennbar : Bool
  /-- Der Weg war „wesentlich auch“ dazu bestimmt, der versicherten Tätigkeit zu dienen (RS0084858). -/
  wesentlichAuchBetrieblich : Bool
  /-- Das betriebliche Interesse überwiegt (ErläutRV 2597 BlgNR XXVII. GP). -/
  betrieblichUeberwiegt : Bool
  deriving DecidableEq, Repr

/-- Schutz eines gemischten Wegs nach dem Rechtssatz RS0084858: nicht eindeutig aufteilbar und
    wesentlich auch betrieblich. Dieser Lesart folgt `Wegstueck.gemischtNichtTrennbar`. -/
def gemischtRechtssatz (g : GemischterWeg) : Bool :=
  g.nichtTrennbar && g.wesentlichAuchBetrieblich

/-- Schutz eines gemischten Wegs nach den ErläutRV 2597 BlgNR XXVII. GP: nicht eindeutig aufteilbar
    und das betriebliche Interesse überwiegt (siehe `## Spannungen`). Das Modell verwendet
    `gemischtRechtssatz`. -/
def gemischtMaterialien (g : GemischterWeg) : Bool :=
  g.nichtTrennbar && g.betrieblichUeberwiegt

/-- Spannung (ErläutRV 2597 BlgNR XXVII. GP gegen RS0084858): Dient ein nicht trennbarer Weg wesentlich
    auch, aber nicht überwiegend der versicherten Tätigkeit, schützt ihn der Rechtssatz
    (`gemischtRechtssatz`, entsprechend `wegGeschuetzt` mit `.gemischtNichtTrennbar`), die Materialien
    nicht (`gemischtMaterialien`). -/
theorem gemischt_rechtssatz_ne_materialien :
    gemischtRechtssatz { nichtTrennbar := true, wesentlichAuchBetrieblich := true,
                         betrieblichUeberwiegt := false } = true ∧
    gemischtMaterialien { nichtTrennbar := true, wesentlichAuchBetrieblich := true,
                          betrieblichUeberwiegt := false } = false ∧
    wegGeschuetzt { stueck := .gemischtNichtTrennbar } = true := by
  decide

/-- Lesart zu § 175 Abs 1a, 1b und Abs 2: Wegschutz für einen Weg, der von einem Telearbeitsort
    ausgeht oder dorthin führt. Bei Telearbeit im weiteren Sinn ist Abs 2 nicht anzuwenden (kein
    Schutz); bei Telearbeit im engeren Sinn gilt der Ort als Arbeitsstätte, das Hindernis der gemeinsamen
    Gebäude von Wohnung und Arbeitsstätte (RS0084866) entfällt dann (Lesart, siehe Befunde). -/
def wegGeschuetztTelearbeit (o : Telearbeitsort) (naheOderUeblich : Bool) (w : Weg) : Bool :=
  wegregelnBeiTelearbeit o naheOderUeblich && wegGeschuetzt { w with wohnungImArbeitsgebaeude := false }

/-- § 175 Abs 6: Verbotswidriges Handeln ändert die Wegprüfung nicht. -/
theorem verbotswidrig_egal (w : Weg) (b : Bool) :
    wegGeschuetzt { w with verbotswidrig := b } = wegGeschuetzt w := by
  rfl

/-! ## Gleichgestellte Unfälle (§ 176 Abs 1 Z 1 und 2) -/

/-- Auswahl der Tätigkeiten des § 176 Abs 1. -/
inductive Taetigkeit where
  /-- Z 1: Betriebsversammlung, Mitglied des Betriebsrates und Ähnliches. -/
  | betriebsratsarbeit
  /-- Z 2: Rettung, Blutspende, Hilfeleistung in Unglücksfällen und Ähnliches. -/
  | rettungOderBlutspende
  deriving DecidableEq, Repr

/-- § 176 Abs 1: Unfall bei der Tätigkeit ist einem Arbeitsunfall gleichgestellt. Z 2 gilt nur,
    wenn der Unglücksfall nicht durch den Retter vorsätzlich herbeigeführt wurde und wenn nicht nach
    anderen unfallversicherungs- oder unfallfürsorgerechtlichen Bestimmungen ein Leistungsanspruch
    besteht. -/
def gleichgestellt (t : Taetigkeit) (vorsaetzlichHerbeigefuehrt anderweitigerAnspruch : Bool) : Bool :=
  match t with
  | .betriebsratsarbeit => true
  | .rettungOderBlutspende => !vorsaetzlichHerbeigefuehrt && !anderweitigerAnspruch

/-! ## Berufskrankheit (§ 177 Abs 1 und 2) -/

/-- Wie eine Krankheit als Berufskrankheit gilt. -/
inductive Berufskrankheit where
  /-- Abs 1: Krankheit der Anlage 1 unter den dort genannten Voraussetzungen. -/
  | nachAnlage1
  /-- Abs 2: Einzelfallfeststellung für eine Krankheit außerhalb der Anlage 1. -/
  | einzelfall
  /-- Keine Berufskrankheit im Sinn des § 177 Abs 1 und 2. -/
  | keine
  deriving DecidableEq, Repr

/-- § 177 Abs 1 und 2. Abs 1: Die Krankheit steht in Anlage 1 (Parameter `inAnlage1`), die dort
    genannten Voraussetzungen sind erfüllt, und sie ist durch die versicherte Beschäftigung in einem
    Unternehmen der Spalte 3 verursacht. Abs 2: Sie steht nicht in der Anlage, der Träger stellt auf
    Grund gesicherter wissenschaftlicher Erkenntnisse fest, dass sie ausschließlich oder überwiegend
    durch schädigende Stoffe oder Strahlen bei der Beschäftigung entstand, und der Bundesminister
    stimmt zu.
    @key 10008147/p177/abs1
    @key 10008147/p177/abs2 -/
def berufskrankheit (inAnlage1 voraussetzungenErfuellt verursachtDurchBeschaeftigung
    traegerFeststellung ministerZustimmung : Bool) : Berufskrankheit :=
  if inAnlage1 then
    (if voraussetzungenErfuellt && verursachtDurchBeschaeftigung then .nachAnlage1 else .keine)
  else if traegerFeststellung && ministerZustimmung then .einzelfall
  else .keine

/-! ## Sätze -/

/-- § 175 Abs 1 genau dann, wenn alle drei Zusammenhänge bestehen. -/
theorem arbeitsunfall_gdw (o z u : Bool) :
    arbeitsunfall o z u = true ↔ o = true ∧ z = true ∧ u = true := by
  cases o <;> cases z <;> cases u <;> simp [arbeitsunfall]

/-- RS0084229: Der örtliche Zusammenhang allein genügt nicht (und ebenso nicht der zeitliche oder
    ursächliche allein). -/
theorem ort_allein_genuegt_nicht :
    arbeitsunfall true false false = false ∧ arbeitsunfall false true false = false ∧
    arbeitsunfall false false true = false := by
  decide

/-- Ein abtrennbares privates Wegstück (Einkauf, Umweg) ist nie geschützt (RS0084858, RS0114906). -/
theorem privates_wegstueck_ungeschuetzt (w : Weg) (h : w.stueck = .eigenwirtschaftlich) :
    wegGeschuetzt w = false := by
  simp [wegGeschuetzt, h]

/-- Ein Kinderweg ohne Aufsichtspflicht ist nie geschützt (Z 10). -/
theorem kinderWeg_ohne_aufsicht (w : Weg) (h : w.stueck = .kinderbringen)
    (h2 : w.aufsichtspflicht = false) : wegGeschuetzt w = false := by
  simp [wegGeschuetzt, h, h2]

/-- Ein Weg, der nicht Teil des Arbeitswegs ist, ist nie geschützt (RS0084884, RS0085020). -/
theorem kein_arbeitsweg_kein_schutz (w : Weg) (h : w.teilDesArbeitswegs = false) :
    wegGeschuetzt w = false := by
  simp [wegGeschuetzt, h]

/-- Telearbeit im weiteren Sinn: Abs 2 ist nicht anzuwenden, also kein Wegschutz. -/
theorem weites_telearbeit_ohne_wegschutz (n : Bool) :
    wegregelnBeiTelearbeit .sonstiger n = false := by
  rfl

/-- Telearbeit im weiteren Sinn: Auf keinem Weg gibt es Schutz, welches Wegstück es auch ist. -/
theorem telearbeit_weit_kein_wegschutz (n : Bool) (w : Weg) :
    wegGeschuetztTelearbeit .sonstiger n w = false := by
  simp [wegGeschuetztTelearbeit, wegregelnBeiTelearbeit, engerenSinn]

/-- Homeoffice (eigene Wohnung): Der Wegschutz folgt der gewöhnlichen Wegprüfung ohne das Hindernis
    „selbes Gebäude“ (Lesart zu Abs 1b). -/
theorem telearbeit_wohnung_wegschutz (n : Bool) (w : Weg) :
    wegGeschuetztTelearbeit .eigeneWohnung n w
      = wegGeschuetzt { w with wohnungImArbeitsgebaeude := false } := by
  simp [wegGeschuetztTelearbeit, wegregelnBeiTelearbeit, engerenSinn]

/-- Telearbeit im engeren Sinn: Die eigene Wohnung gilt immer als Arbeitsstätte (Abs 1b). -/
theorem telearbeit_eng_wie_arbeitsstaette (n : Bool) :
    wegregelnBeiTelearbeit .eigeneWohnung n = true := by
  rfl

/-- Rettung: gleichgestellt nur ohne Vorsatz des Retters und ohne anderen Leistungsanspruch. -/
theorem rettung_nur_ohne_vorsatz_und_anspruch (v a : Bool) :
    gleichgestellt .rettungOderBlutspende v a = true ↔ v = false ∧ a = false := by
  cases v <;> cases a <;> simp [gleichgestellt]

/-- Eine Berufskrankheit nach Abs 2 gibt es nur für Krankheiten außerhalb der Anlage 1. -/
theorem einzelfall_nur_ausserhalb_anlage (a b c d e : Bool)
    (h : berufskrankheit a b c d e = .einzelfall) : a = false := by
  cases a <;> simp [berufskrankheit] at h ⊢
  split at h <;> simp at h

/-! ## Beispiele (Nicht-Leerheit, alle Ausgänge) -/

/-- Beispiel: Sturz am Arbeitsplatz während der Arbeitszeit bei der Arbeit. -/
example : arbeitsunfall true true true = true := by decide

/-- Beispiel Wegstück: direkter Heimweg geschützt, Einkaufsumweg nicht, Unterbrechung im
    Vorübergehen geschützt. -/
example :
    wegGeschuetzt { stueck := .arbeitsweg } = true ∧
    wegGeschuetzt { stueck := .eigenwirtschaftlich } = false ∧
    wegGeschuetzt { stueck := .geringfuegigeUnterbrechung } = true ∧
    wegGeschuetzt { stueck := .gemischtNichtTrennbar } = true := by
  decide

/-- RS0085024: Kind aus dem Kindergarten abgeholt, danach zur Wohnung (Weg von der Arbeitsstätte
    unbeeinträchtigt, Aufsichtspflicht): geschützt. -/
theorem kinderWeg_kindergarten :
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := true } = true := by
  decide

/-- Beispiel Wohnung im Arbeitsgebäude (RS0084866): nicht geschützt. -/
example : wegGeschuetzt { stueck := .arbeitsweg, wohnungImArbeitsgebaeude := true } = false := by
  decide

/-- Beispiel Telearbeit: Homeoffice, nur dienstlich, zeitlich: Arbeitsunfall nach Abs 1a. -/
example : telearbeitUnfall true true = true ∧ telearbeitUnfall true false = false := by decide

/-- Beispiel Wegschutz bei Telearbeit: Vom Homeoffice zum Kindergarten (Aufsichtspflicht) geschützt,
    obwohl Wohnung und Arbeitsstätte im selben Gebäude liegen; bei Telearbeit im weiteren Sinn nicht;
    ein Einkaufsumweg bleibt auch vom Homeoffice aus ungeschützt. -/
example :
    wegGeschuetztTelearbeit .eigeneWohnung false
      { stueck := .kinderbringen, aufsichtspflicht := true, wohnungImArbeitsgebaeude := true } = true ∧
    wegGeschuetztTelearbeit .sonstiger false
      { stueck := .kinderbringen, aufsichtspflicht := true } = false ∧
    wegGeschuetztTelearbeit .eigeneWohnung false { stueck := .eigenwirtschaftlich } = false := by
  decide

/-- Beispiel Telearbeitsorte: Coworking nur in der Nähe im engeren Sinn. -/
example : engerenSinn .coworking true = true ∧ engerenSinn .coworking false = false ∧
    engerenSinn .sonstiger true = false ∧ engerenSinn .eigeneWohnung false = true ∧
    engerenSinn .wohnungAngehoeriger true = true := by decide

/-- Beispiel Gleichstellung: Betriebsrat ja, Rettung ja, Rettung mit anderem Anspruch nein. -/
example : gleichgestellt .betriebsratsarbeit true true = true ∧
    gleichgestellt .rettungOderBlutspende false false = true ∧
    gleichgestellt .rettungOderBlutspende false true = false ∧
    gleichgestellt .rettungOderBlutspende true false = false := by decide

/-- Beispiel Berufskrankheit: alle drei Ausgänge. -/
example : berufskrankheit true true true false false = .nachAnlage1 ∧
    berufskrankheit false false false true true = .einzelfall ∧
    berufskrankheit true true false true true = .keine ∧
    berufskrankheit false false false true false = .keine := by decide

/-! ## Weitere Tätigkeiten und Wege (§ 175 Abs 2 Z 2 bis 9) -/

/-- Wo die versicherte Person während einer Arbeitspause lebenswichtige Bedürfnisse befriedigt (§ 175 Abs 2 Z 7). -/
inductive Pausenort where
  /-- In der Nähe der Arbeits- oder Ausbildungsstätte, außerhalb der Wohnung. -/
  | naeheArbeit
  /-- In der eigenen Wohnung (auch wenn sie nahe liegt). -/
  | eigeneWohnung
  | anderswo
  deriving DecidableEq, Repr

/-- Von wo aus gearbeitet wird: an der Arbeitsstätte oder in Telearbeit (§ 175 Abs 1a Z 1 und 2). -/
inductive Arbeitsort where
  | betrieb
  | telearbeit (o : Telearbeitsort) (naheOderUeblich : Bool)
  deriving DecidableEq, Repr

/-- § 175 Abs 1b Satz 2: Für Telearbeit im weiteren Sinn ist Abs 2 nicht anzuwenden. -/
def abs2Anwendbar : Arbeitsort → Bool
  | .betrieb => true
  | .telearbeit o n => engerenSinn o n

/-- Die Tatbestände des § 175 Abs 2 Z 2 bis 9, jeder mit seinen eigenen Voraussetzungen. -/
inductive Sondertatbestand where
  /-- Z 2 erster Fall: Weg zu Arzt, Zahnbehandlung oder Vorsorgeuntersuchung; `vorherBekanntgegeben`: dem Dienstgeber oder einer
      befugten Person vor Antritt des Weges. -/
  | arztweg (vorherBekanntgegeben : Bool)
  /-- Z 2 zweiter Fall: Untersuchung auf Grund von Vorschrift oder Anordnung. -/
  | angeordneteUntersuchung
  /-- Z 3: Tätigkeit, zu der der Dienstgeber oder sein Beauftragter herangezogen hat. -/
  | herangezogen
  /-- Z 4: Gewinnung und Verarbeitung von Produkten, die als Sachbezüge gewährt werden. -/
  | sachbezug
  /-- Z 5: Arbeitsgerät verwahren, befördern, instand halten, erneuern; `mitBeschaeftigung`: mit der Beschäftigung zusammenhängend. -/
  | arbeitsgeraet (mitBeschaeftigung : Bool)
  /-- Z 6: Inanspruchnahme der beruflichen Vertretung; `mitBeschaeftigung`: mit der Beschäftigung zusammenhängend. -/
  | berufsvertretung (mitBeschaeftigung : Bool)
  /-- Z 7: Befriedigung lebenswichtiger Bedürfnisse in der Arbeitszeit oder Pause; `aufDemWeg`: der Unfall geschieht auf dem Weg
      dorthin oder zurück, sonst bei der Befriedigung selbst. -/
  | pause (ort : Pausenort) (aufDemWeg : Bool)
  /-- Z 8: Weg zum Geldinstitut zur Behebung des unbar überwiesenen Entgelts. -/
  | bankweg
  /-- Z 9: Fahrgemeinschaft; `mitAnderenAufWegNachZ1`: alle auf einem Weg nach Z 1. -/
  | fahrgemeinschaft (mitAnderenAufWegNachZ1 : Bool)
  deriving DecidableEq, Repr

/-- § 175 Abs 2 Z 2 bis 9: Fällt der Unfall unter eine dieser Ziffern? `false` heißt nur: nicht nach ihnen; ob er nach Abs 1 oder
    1a ein Arbeitsunfall ist, bleibt davon unberührt.
    @key 10008147/p175/abs2/satz1
    @key 10008147/p175/abs2/z2
    @key 10008147/p175/abs2/z3
    @key 10008147/p175/abs2/z4
    @key 10008147/p175/abs2/z5
    @key 10008147/p175/abs2/z6
    @key 10008147/p175/abs2/z7
    @key 10008147/p175/abs2/z8
    @key 10008147/p175/abs2/z9 -/
def sondertatbestand (a : Arbeitsort) (t : Sondertatbestand) : Bool :=
  abs2Anwendbar a &&
    match t with
    | .arztweg bekannt => bekannt
    | .arbeitsgeraet z => z
    | .berufsvertretung z => z
    | .pause .naeheArbeit _ => true
    | .pause .eigeneWohnung weg => weg
    | .pause .anderswo _ => false
    | .fahrgemeinschaft z1 => z1
    | _ => true

theorem asvg_arztweg_bekanntgeben :
    sondertatbestand .betrieb (.arztweg true) = true ∧ sondertatbestand .betrieb (.arztweg false) = false ∧
    sondertatbestand .betrieb .angeordneteUntersuchung = true ∧ sondertatbestand .betrieb .herangezogen = true ∧
    sondertatbestand .betrieb .sachbezug = true ∧ sondertatbestand .betrieb .bankweg = true ∧
    sondertatbestand .betrieb (.arbeitsgeraet true) = true ∧ sondertatbestand .betrieb (.arbeitsgeraet false) = false ∧
    sondertatbestand .betrieb (.berufsvertretung true) = true ∧ sondertatbestand .betrieb (.berufsvertretung false) = false ∧
    sondertatbestand .betrieb (.fahrgemeinschaft true) = true ∧ sondertatbestand .betrieb (.fahrgemeinschaft false) = false := by
  decide

/-- Befund: In der Pause ist der Weg auch nach Hause geschützt, das Essen selbst nur in der Nähe der Arbeitsstätte außerhalb der
    Wohnung (Z 7). -/
theorem asvg_pause_wohnung :
    sondertatbestand .betrieb (.pause .eigeneWohnung true) = true ∧ sondertatbestand .betrieb (.pause .eigeneWohnung false) = false ∧
    sondertatbestand .betrieb (.pause .naeheArbeit false) = true ∧ sondertatbestand .betrieb (.pause .naeheArbeit true) = true ∧
    sondertatbestand .betrieb (.pause .anderswo true) = false := by
  decide

/-- Befund: Bei Telearbeit im weiteren Sinn, etwa im Café, greift keine Ziffer des Abs 2; im Homeoffice schon. -/
theorem asvg_abs2_nicht_bei_weiter_telearbeit :
    sondertatbestand (.telearbeit .sonstiger true) (.pause .naeheArbeit true) = false ∧
    sondertatbestand (.telearbeit .coworking false) .herangezogen = false ∧
    sondertatbestand (.telearbeit .eigeneWohnung false) .herangezogen = true ∧
    sondertatbestand (.telearbeit .coworking true) .bankweg = true := by
  decide

/-! ## Gleichstellung: Leistungen ohne Versicherung und Rettung im Nachbarstaat (§ 176 Abs 3 und 4) -/

/-- § 176 Abs 3: Werden die Leistungen der Unfallversicherung für eine Tätigkeit nach `ziffer` (1 bis 13) auch Nichtversicherten
    gewährt? `karenz`: Kursbesuch (Z 5) in einer Karenz nach MSchG oder VKG ohne Anspruch nach § 7 Abs 3 B-KUVG. -/
def leistungOhneVersicherung (ziffer : Nat) (karenz : Bool) : Bool :=
  [2, 3, 6, 7, 8, 10, 13].contains ziffer || (decide (ziffer = 5) && karenz)

theorem asvg_ohne_versicherung :
    leistungOhneVersicherung 2 false = true ∧ leistungOhneVersicherung 1 false = false ∧
    leistungOhneVersicherung 5 false = false ∧ leistungOhneVersicherung 5 true = true ∧
    leistungOhneVersicherung 9 true = false ∧ leistungOhneVersicherung 13 false = true := by decide

/-- § 176 Abs 4: Eine Rettung in einem Nachbarstaat ist gleichgestellt, wenn die tätige Person österreichische Staatsbürgerin oder
    österreichischer Staatsbürger mit Wohnsitz im Inland ist.
    @key 10008147/p176/abs4 -/
def rettungImNachbarstaat (nachbarstaat oesterreicher wohnsitzInland : Bool) : Bool :=
  nachbarstaat && oesterreicher && wohnsitzInland

theorem asvg_rettung_nachbarstaat :
    rettungImNachbarstaat true true true = true ∧ rettungImNachbarstaat false true true = false ∧
    rettungImNachbarstaat true false true = false ∧ rettungImNachbarstaat true true false = false := by decide

/-! ## Unterkunft nahe der Arbeit, Alkohol, Unterbrechung des Weges -/

open AustrianLawLean.Grundlagen.Wertung in
/-- § 175 Abs 2 Z 1 zweiter Halbsatz: Wer wegen der Entfernung seines ständigen Aufenthaltsortes eine Unterkunft bei der Arbeit hat, ist
    auf dem Weg vom oder zum ständigen Aufenthaltsort nicht allein deshalb ausgeschlossen; es gilt die gewöhnliche Wegprüfung. Ohne solche
    Unterkunft regelt der Halbsatz nichts (offen). `w` beschreibt den Weg.
    @key 10008147/p175/abs2/z1 -/
def wegZumStaendigenAufenthaltsort (unterkunftWegenEntfernung : Bool) (w : Weg) : Wertung :=
  if unterkunftWegenEntfernung then Wertung.ofBool (wegGeschuetzt w) else .offen

open AustrianLawLean.Grundlagen.Wertung in
/-- RS0084617: Steht die Alkoholisierung dem Versicherungsschutz nicht entgegen? Nein, wenn sie die rechtlich erhebliche Ursache war; ja,
    wenn sie nicht alkoholisiert war oder der Zusammenhang rein zufällig war. Sonst offen. -/
def alkoholStehtNichtEntgegen (alkoholisiert : Bool) (rechtlichErheblicheUrsache reinZufaellig : Wertung) : Wertung :=
  if !alkoholisiert then .ja
  else match rechtlichErheblicheUrsache, reinZufaellig with
    | .ja, .ja => .offen
    | .ja, _ => .nein
    | _, .ja => .ja
    | _, _ => .offen

open AustrianLawLean.Grundlagen.Wertung in
/-- RS0083967: Steht eine private Unterbrechung dem Schutz nicht entgegen? Während einer erheblichen Unterbrechung nein; während einer nicht
    erheblichen ist die Frage dem Wegstück (`Wegstueck.geringfuegigeUnterbrechung`) überlassen, hier offen. Danach lebt der Schutz wieder
    auf, außer der Zusammenhang ist endgültig gelöst. -/
def unterbrechungStehtNichtEntgegen (waehrendDerUnterbrechung : Bool) (erheblich endgueltigGeloest : Wertung) : Wertung :=
  if waehrendDerUnterbrechung then (match erheblich with | .ja => .nein | _ => .offen)
  else match endgueltigGeloest with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- Nach einer Unterbrechung besteht der Schutz genau dann nicht mehr, wenn der Zusammenhang endgültig gelöst ist, und zwar unabhängig davon,
    wie erheblich die Unterbrechung war. -/
theorem asvg_nach_unterbrechung (e1 e2 g : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    unterbrechungStehtNichtEntgegen false e1 g = unterbrechungStehtNichtEntgegen false e2 g ∧
    (unterbrechungStehtNichtEntgegen false e1 g = .nein ↔ g = .ja) := by
  cases g <;> simp [unterbrechungStehtNichtEntgegen]

open AustrianLawLean.Grundlagen.Wertung in
example : alkoholStehtNichtEntgegen false .ja .nein = .ja ∧ alkoholStehtNichtEntgegen true .ja .nein = .nein ∧
    alkoholStehtNichtEntgegen true .nein .ja = .ja ∧ alkoholStehtNichtEntgegen true .nein .nein = .offen ∧
    alkoholStehtNichtEntgegen true .offen .offen = .offen ∧ alkoholStehtNichtEntgegen true .ja .ja = .offen ∧
    alkoholStehtNichtEntgegen true .ja .offen = .nein := by decide

open AustrianLawLean.Grundlagen.Wertung in
example : unterbrechungStehtNichtEntgegen true .ja .offen = .nein ∧ unterbrechungStehtNichtEntgegen true .nein .offen = .offen ∧
    unterbrechungStehtNichtEntgegen true .offen .offen = .offen ∧ unterbrechungStehtNichtEntgegen false .ja .nein = .ja ∧
    unterbrechungStehtNichtEntgegen false .ja .ja = .nein ∧ unterbrechungStehtNichtEntgegen false .ja .offen = .offen := by decide

open AustrianLawLean.Grundlagen.Wertung in
example : wegZumStaendigenAufenthaltsort true { stueck := .arbeitsweg } = .ja ∧
    wegZumStaendigenAufenthaltsort true { stueck := .eigenwirtschaftlich } = .nein ∧
    wegZumStaendigenAufenthaltsort false { stueck := .arbeitsweg } = .offen := by decide

example : istHomeoffice true false = true ∧ istHomeoffice false true = true ∧ istHomeoffice false false = false ∧
    naheAngehoerige (.verwandt 3) = true ∧ naheAngehoerige (.verwandt 4) = false ∧ naheAngehoerige (.verwandt 1) = true ∧
    naheAngehoerige (.verwandt 0) = false ∧ naheAngehoerige .ehegatteOderEingetragenerPartner = true ∧
    naheAngehoerige .schwiegerWahlStiefeltern = true ∧ naheAngehoerige .lebensgefaehrte = true ∧
    naheAngehoerige .elternOderKindDesLebensgefaehrten = true ∧ naheAngehoerige .schwiegerWahlStiefkind = true ∧
    naheAngehoerige .sonstige = false ∧ istCoworking true true = true ∧ istCoworking false true = false ∧
    istCoworking true false = false := by decide

end AustrianLawLean.ASVG.Arbeitsunfall
