import AustrianLawLean.Grundlagen.Pflichtschablone
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Grundverkehrsgesetz 2023 (S.GVG): Zustimmung zu Rechtsgeschäften über land- und forstwirtschaftliche Grundstücke (§§ 7 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Grundverkehrsgesetz 2023, Gesetzesnummer 20001397, Fassung vom 22. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 1 (`LSB40029588`), § 7 (`LSB40029593`), § 8 (`LSB40029594`), § 9 (`LSB40029595`).
Die RIS-Fassungen der §§ 7 bis 9 sind nach der RIS-Angabe ab 1. September 2025 gültig (`ab 2025-09-01`).

Zitate (wörtlich, RIS):
* **§ 7 Abs 1 (Einleitung):** „Unter Lebenden abgeschlossene Rechtsgeschäfte, die ein land- oder forstwirtschaftliches Grundstück betreffen, bedürfen zu ihrer vollen Wirksamkeit der Zustimmung der Grundverkehrsbehörde, wenn sie zum Gegenstand haben:“
* **§ 7 Abs 1 Z 1 und Z 2 (Auszug):** „die Übertragung des Eigentums“; „die Einräumung des Fruchtnießungsrechtes gemäß § 509 ABGB oder des Rechtes des Gebrauches gemäß § 504 ABGB“
* **§ 7 Abs 1 Z 4 (Auszug):** „die Bestandgabe von und, mit Ausnahme von Geh-, Fahr-, Bringungs-, Seil- und Leitungsrechten und der Dienstbarkeit der Schiabfahrt, die Einräumung sonstiger Nutzungs- und Benutzungsrechte an a) einer Fläche von mehr als 0,5 ha oder b) Gebäuden (§ 2 Abs 1 Z 2) oder Teilen davon“
* **§ 7 Abs 2 Z 1 lit a (Auszug):** „Rechtsgeschäfte, die zwischen Ehegatten oder eingetragenen Partnern abgeschlossen werden“
* **§ 8 Abs 1 (Einleitung):** „Die nach § 7 erforderliche Zustimmung darf nur erteilt werden, wenn a) das Rechtsgeschäft den Zielen gemäß § 1 Abs 2 nicht widerspricht, oder b) ein öffentliches Interesse an Nutzung auf Grund des Rechtsgeschäfts besteht, welches eine Beeinträchtigung der Ziele des § 1 Abs 2 überwiegt und kein Versagungsgrund gemäß § 9 vorliegt.“
* **§ 9 Abs 1 (Einleitung, Auszug):** „Einem Rechtsgeschäft ist die Zustimmung zu versagen, wenn 1. zu befürchten ist, dass […]“
* **§ 9 Abs 1 Z 6 und Z 7:** „die Gegenleistung den gemäß § 6 ermittelten Wert erheblich überschreitet“; „die Bewirtschaftung entsprechend den Zielen dieses Gesetzes oder bei einem Erwerb zu einem anderen Zweck dessen nachhaltige Verwirklichung nicht gewährleistet ist“
* **§ 9 Abs 2:** „Die Versagungsgründe gemäß Abs 1 Z 1 lit a, b und c, Z 2, 3, 4, 5, 6 sowie 8 sind nicht anzuwenden, wenn ein öffentliches Interesse an der Nutzung auf Grund des Rechtsgeschäfts und allenfalls dafür notwendiger unmittelbar folgender Rechtsgeschäfte besteht, welche die Beeinträchtigung des Schutzzweckes des jeweiligen Versagungsgrundes überwiegt.“

## Rechtsprechung

Abgefragt im RIS mit dem Kurztitel ‚GVG Slbg 2023‘ (22. Dezember 2026) bei VwGH (9 Treffer), VfGH (0), Lvwg (5) und OGH (0),
dazu Volltextsuche ‚Grundverkehrsgesetz Salzburg‘ bei allen vier. Gelesen wurden die nachstehenden Entscheidungen; die übrigen
Treffer nur als Liste.

* VwGH 30. 6. 2026, Ra 2025/11/0051 (ECLI:AT:VWGH:2026:RA2025110051.L01): Land- oder forstwirtschaftlich sind nach § 2 Abs 1
  Z 1 lit a Grundstücke, die überwiegend so genutzt werden oder überwiegend einer solchen Nutzung dienen (Eingabe
  `landForstlich`).
* VwGH 3. 9. 2026, Ro 2025/11/0014 (ECLI:AT:VWGH:2026:RO2025110014.J01, zu § 16 Abs 1 Z 2): Die Novelle LGBl. Nr. 75/2025 gilt
  nach § 73 Abs 1 ab 1. September 2025 ohne Übergangsregel.
* LVwG Salzburg 30. 10. 2025, 405-1/1338/1/19-2025 (ECLI:AT:LVWGSA:2025:405.1.1338.1.19.2025, zu § 9 Abs 1 Z 1 lit d,
  bloße Kapitalanlage; nur Rechtssätze gelesen): Ob eine bloße Kapitalanlage vorliegt, ist aus der Sicht des Erwerbers
  zu beurteilen.

## Unionsrecht

Zum Vorarlberger Grundverkehrsgesetz hat der EuGH (23. 9. 2003, C-452/01, Ospelt) die Genehmigungspflicht beim Erwerb
landwirtschaftlicher Grundstücke grundsätzlich zugelassen, aber nicht die Versagung in jedem Fall fehlender
Selbstbewirtschaftung. Das Modell prüft die Vereinbarkeit mit Unionsrecht nicht; Ergebnisse zu § 9 Abs 1 Z 7 und zum
Eintrittsrecht stehen unter diesem Vorbehalt.

## Befunde

* `nicht_ueberwindbar_bleibt`: Die Versagungsgründe, die § 9 Abs 2 nicht nennt (§ 9 Abs 1 Z 1 lit d und e, Z 7), bleiben
  auch dann bestehen, wenn für jeden Grund ein überwiegendes öffentliches Interesse festgestellt ist.
* `versagt_gdw`: Die Zustimmung ist genau dann zu versagen, wenn ein Grund vorliegt, der entweder nicht überwindbar ist oder
  für den das Überwiegen des öffentlichen Interesses verneint ist. Das Überwiegen wird je Grund beurteilt
  (`beispiel_oi_nur_ein_grund`: Es kann den Großgrundbesitz überwiegen und die Agrarstruktur nicht).
* `eintrittsrecht_offen_gdw`: Bei höchstens 0,1 ha hängt das Eintrittsrecht (§ 9 Abs 1 Z 8) am Satzbau der lit a, wenn das
  Grundstück rein landwirtschaftlich ist und die übrigen Merkmale feststehen; das Ergebnis bleibt dann offen. Bei anderen
  Grundstücken scheidet der Grund aus.
* Die Flächengrenze der Bestandgabe und der sonstigen Nutzungsrechte (§ 7 Abs 1 Z 4 lit a): mehr als 5 000 m² lösen die
  Pflicht aus, 5 000 m² nicht (`beispiel_bestand_unten`, `beispiel_bestand_oben`).

Kein Befund, nur Entfaltung der Definitionen: `gehemmt_ohne_zustimmung`, `erteilt_nicht_gehemmt`,
`versagt_schliesst_voraussetzungen_aus`.

## Lesarten

* **Annahme zu § 9 Abs 1:** Die Wertung zu jedem Grund meint den Grund samt seinen eigenen Ausnahmen (Arrondierung und
  Österreichische Bundesforste in Z 1 lit a, untergeordneter Teil in Z 1 lit c, Erwerbe durch Ehegatten oder Miteigentümer
  in Z 4). Das Modell zerlegt nur Z 2 (Restteile und Interesse an der Erhaltung) und Z 8 (Eintrittsrecht).
* **Offen gelassen (§ 9 Abs 1 Z 8 lit a):** „an landwirtschaftlichen Grundstücken oder an land- und forstwirtschaftlichen
  Grundstücken mit einer Fläche von mehr als 0,1 ha“: Die Fläche kann sich auf beide Gruppen beziehen oder nur auf die
  zweite. Bei einem rein landwirtschaftlichen Grundstück bis 0,1 ha ist das Merkmal deshalb `offen` (`eintrittFlaeche`).
* **Annahme zu § 8 Abs 1:** „darf nur erteilt werden, wenn“ nennt notwendige Voraussetzungen. „und kein Versagungsgrund
  gemäß § 9 vorliegt“ wirkt wegen § 9 Abs 1 für beide Fälle (lit a und lit b).

## Nicht modelliert

* Erwerb von Todes wegen: § 7 Abs 1 erfasst nur Rechtsgeschäfte unter Lebenden. Jedes `Geschaeft` ist ein solches.

* Ausländergrundverkehr (§§ 22 ff.): Ein nicht gleichgestellter Ausländer braucht nach § 24 auch dort eine Zustimmung, wo
  § 7 keine verlangt (etwa bei jeder Bestandgabe, § 24 Abs 1 Z 4). `zustimmungspflicht` und `wirksamkeitGehemmt` sprechen
  nur über §§ 7 bis 9.
* § 1 Abs 2 (Ziele) als eigene Prüfung; die Zielwidrigkeit ist eine Eingabe (`zielNichtWidersprochen`).
* § 2 (land- und forstwirtschaftliche Grundstücke) und die Begriffe Landwirt und Forstwirt: Eingaben (`landForstlich`,
  `erwerberNichtLandwirt`).
* § 6 (Wert der Gegenleistung): Wertung zum Grund `gegenleistung`.
* § 7 Abs 1 Z 3, 3a und 5 (Baurecht, Superädifikat, Rechte an juristischen Personen): nicht modelliert.
* § 7 Abs 2 Z 1 lit b bis e und Z 2 bis 17 (weitere Ausnahmen): zusammen eine Eingabe (`andereAusnahme`), ihre
  Voraussetzungen sind nicht zerlegt.
* § 8 Abs 2 (kein Widerspruch zu den Zielen) und Abs 3, § 9 Abs 3 (Belegpflichten): nicht modelliert.
* § 10 (Bewirtschaftungsverpflichtung), § 11 ff. (Baugrundstücke), §§ 30 ff. und § 32 (Verfahren, Ausübung des
  Eintrittsrechts): nicht modelliert.
* § 29 Abs 1 (Kumulationsprinzip: die Zustimmung nach einem Abschnitt darf nicht erteilt werden, wenn die nach einem
  anderen zu versagen wäre): nicht modelliert.
* Übergangsrecht (§§ 71 bis 73, gelesen): Die genannte Fassung der §§ 7 bis 9 gilt ab dem 1. September 2025 (LGBl Nr 75/2025).
  Das Gesetz gilt seit 1. März 2023 (§ 71 Abs 1); nach § 72 Abs 2 ist das Grundverkehrsgesetz 2001 weiter anzuwenden, vor
  allem auf öffentlich beurkundete frühere Rechtsgeschäfte und auf damals anhängige Verfahren. Zur Fassung vor dem
  1. September 2025 enthält § 73 keine Übergangsregel. Das Modell rechnet die genannte Fassung und hat für ältere Lagen keine
  Eingabe.
-/
-- Modultabelle: §§ 7 bis 9 S.GVG (Zustimmungspflicht, Voraussetzungen, Versagungsgründe) | `versagt_gdw`, `nicht_ueberwindbar_bleibt`

namespace AustrianLawLean.SbgGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Pflichtschablone (oderListe oderListe_eq_ja)

/-- Art des Rechtsgeschäfts (§ 7 Abs 1 Z 1, Z 2, Z 4; die übrigen Fälle sind nicht modelliert). -/
inductive Art where
  /-- § 7 Abs 1 Z 1: die Übertragung des Eigentums. -/
  | eigentum
  /-- § 7 Abs 1 Z 2: Einräumung des Fruchtnießungsrechtes oder des Gebrauchsrechtes. -/
  | fruchtnutzGebrauch
  /-- § 7 Abs 1 Z 4: die Bestandgabe. -/
  | bestandgabe
  /-- § 7 Abs 1 Z 4: die Einräumung sonstiger Nutzungs- und Benutzungsrechte. -/
  | sonstigeNutzung
  deriving DecidableEq, Repr

/-- Ein unter Lebenden abgeschlossenes Rechtsgeschäft nach § 7: Tatsachen und, für die nicht zerlegten Ausnahmen, eine Wertung. -/
structure Geschaeft where
  /-- Art des Rechts (§ 7 Abs 1 Z 1, Z 2, Z 4). -/
  art : Art
  /-- Fläche in Quadratmetern, an der das Recht besteht (§ 7 Abs 1 Z 4 lit a). -/
  flaecheM2 : Nat
  /-- Bezieht sich das Recht auf Gebäude oder Gebäudeteile (§ 7 Abs 1 Z 4 lit b)? -/
  gebaeude : Bool
  /-- Ist das Grundstück land- oder forstwirtschaftlich (§ 2)? -/
  landForstlich : Bool
  /-- Geh-, Fahr-, Bringungs-, Seil- oder Leitungsrecht oder Dienstbarkeit der Schiabfahrt (Ausnahme in Z 4, nur für sonstige
      Nutzungsrechte). -/
  wegeLeitungsOderSchirecht : Bool
  /-- Geschäft zwischen Ehegatten oder eingetragenen Partnern (§ 7 Abs 2 Z 1 lit a)? -/
  zwischenEhegatten : Bool
  /-- Trifft eine andere Ausnahme des § 7 Abs 2 (Z 1 lit b bis e, Z 2 bis 17) zu? -/
  andereAusnahme : Wertung

/-- Tatbestand des § 7 Abs 1: Art des Rechts; bei Z 4 mehr als 5 000 m² oder ein Gebäude, bei sonstigen Nutzungsrechten
    nicht für Wege-, Leitungs- und Schiabfahrtsrechte. -/
def zustimmungspflichtTatbestand (g : Geschaeft) : Bool :=
  g.landForstlich && match g.art with
    | .eigentum => true
    | .fruchtnutzGebrauch => true
    | .bestandgabe => decide (g.flaecheM2 > 5000) || g.gebaeude
    | .sonstigeNutzung => !g.wegeLeitungsOderSchirecht && (decide (g.flaecheM2 > 5000) || g.gebaeude)

/-- Zustimmungspflicht nach § 7 (ohne den Ausländergrundverkehr der §§ 22 ff.): Tatbestand des § 7 Abs 1, keine Ausnahme für Ehegatten (§ 7 Abs 2 Z 1 lit a) und keine andere
    Ausnahme des § 7 Abs 2. Ist eine andere Ausnahme offen, bleibt auch die Pflicht offen. -/
def zustimmungspflicht (g : Geschaeft) : Wertung :=
  und (ofBool (zustimmungspflichtTatbestand g && !g.zwischenEhegatten)) (nicht g.andereAusnahme)

/-- Fehlt dem Geschäft wegen § 7 Abs 1 die volle Wirksamkeit? Ja, wenn es der Zustimmung bedarf und sie nicht erteilt ist.
    `erteilt` ist eine Tatsache (liegt die Zustimmung vor?), kein Urteil darüber, ob sie erteilt werden dürfte. `nein` heißt
    nur, dass § 7 Abs 1 die Wirksamkeit nicht hemmt; andere Wirksamkeitserfordernisse prüft das Modell nicht. -/
def wirksamkeitGehemmt (g : Geschaeft) (erteilt : Bool) : Wertung :=
  und (zustimmungspflicht g) (ofBool (!erteilt))

/-- Die Versagungsgründe des § 9 Abs 1. -/
inductive Grund where
  /-- Z 1 lit a: Großgrundbesitz. -/
  | grossgrundbesitz
  /-- Z 1 lit b: Eigenjagdgebiete ohne überwiegendes land- oder forstwirtschaftliches Interesse. -/
  | eigenjagd
  /-- Z 1 lit c: Weiterveräußerung mit Gewinn. -/
  | weiterveraeusserung
  /-- Z 1 lit d: bloße Kapitalanlage. -/
  | kapitalanlage
  /-- Z 1 lit e: Entzug ohne zureichenden Grund. -/
  | entzug
  /-- Z 2: Restteile reichen nicht für einen leistungsfähigen Betrieb, dessen Erhaltung im Interesse liegt. -/
  | restteile
  /-- Z 3: Zerstörung der Flurverfassung. -/
  | flurverfassung
  /-- Z 4: nachteilige Miteigentümerstruktur. -/
  | miteigentum
  /-- Z 5: nachteilige Agrarstruktur. -/
  | agrarstruktur
  /-- Z 6: Gegenleistung erheblich über dem Wert nach § 6. -/
  | gegenleistung
  /-- Z 7: Bewirtschaftung nicht gewährleistet. -/
  | bewirtschaftung
  /-- Z 8: Eintrittsrecht eines Landwirts oder Forstwirts. -/
  | eintrittsrecht
  deriving DecidableEq, Repr

/-- Alle Gründe des § 9 Abs 1 in der Reihenfolge des Textes. -/
def alleGruende : List Grund :=
  [.grossgrundbesitz, .eigenjagd, .weiterveraeusserung, .kapitalanlage, .entzug, .restteile, .flurverfassung, .miteigentum,
    .agrarstruktur, .gegenleistung, .bewirtschaftung, .eintrittsrecht]

/-- § 9 Abs 2 nennt Z 1 lit a, b und c, Z 2 bis 6 und Z 8. -/
def Grund.ueberwindbar : Grund → Bool
  | .kapitalanlage | .entzug | .bewirtschaftung => false
  | _ => true

/-- Die Liste enthält jeden Grund. -/
theorem sbg_alle_gruende_vollstaendig (g : Grund) : g ∈ alleGruende := by
  cases g <;> decide

/-- Die Beurteilungen nach §§ 8 und 9. Jede Wertung steht für ein Merkmal; die Voreinstellung ist nur `offen`. -/
structure Pruefung where
  /-- § 8 Abs 1 lit a: das Rechtsgeschäft widerspricht den Zielen des § 1 Abs 2 nicht. -/
  zielNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 lit b: ein öffentliches Interesse an der Nutzung überwiegt die Beeinträchtigung der Ziele. -/
  oeffInteresseZiele : Wertung := offen
  /-- § 9 Abs 1: liegt der Grund vor? (Für `restteile` und `eintrittsrecht` werden die Merkmale unten verwendet.) -/
  befund : Grund → Wertung := fun _ => offen
  /-- § 9 Abs 2: das öffentliche Interesse überwiegt die Beeinträchtigung des Schutzzweckes gerade dieses Grundes. -/
  oeffInteresseUeberwiegt : Grund → Wertung := fun _ => offen
  /-- § 9 Abs 1 Z 2: die verbleibenden Teile reichen für einen leistungsfähigen Betrieb nicht mehr aus. -/
  restteileReichenNicht : Wertung := offen
  /-- § 9 Abs 1 Z 2: die Erhaltung dieses Betriebs liegt im Interesse der Land- und Forstwirtschaft und erscheint vorteilhaft. -/
  erhaltungImInteresse : Wertung := offen
  /-- § 9 Abs 1 Z 8: der Rechtserwerber ist kein Landwirt (lit a) bzw. kein Land- oder Forstwirt (lit b). -/
  erwerberNichtLandwirt : Wertung := offen
  /-- § 9 Abs 1 Z 8: Fläche in Quadratmetern (mehr als 0,1 ha). -/
  eintrittFlaecheM2 : Nat
  /-- § 9 Abs 1 Z 8 lit a, erste Gruppe: rein landwirtschaftliches Grundstück (weder gemischt noch forstwirtschaftlich). -/
  reinLandwirtschaftlich : Bool
  /-- § 9 Abs 1 Z 8: ein Landwirt ist bereit und im Stande (lit b: ein Land- oder Forstwirt), zu gleichen Bedingungen nach § 32 zu erwerben. -/
  landwirtBereit : Wertung := offen
  /-- § 9 Abs 1 Z 8 letzter Satz: der Erwerb durch den Rechtserwerber entspricht besser den Zielen oder Schutzzwecken. -/
  besondereUmstaende : Wertung := offen

/-- Flächenmerkmal des § 9 Abs 1 Z 8: über 0,1 ha erfüllt; darunter bei rein landwirtschaftlichen Grundstücken `offen`
    (zwei Lesarten der lit a), sonst nicht erfüllt. -/
def eintrittFlaeche (p : Pruefung) : Wertung :=
  if p.eintrittFlaecheM2 > 1000 then ja else if p.reinLandwirtschaftlich then offen else nein

/-- Ob ein Grund des § 9 Abs 1 vorliegt. Z 2 und Z 8 werden aus ihren Merkmalen gebildet, die übrigen sind die Wertung. -/
def liegtVor (p : Pruefung) : Grund → Wertung
  | .restteile => und p.restteileReichenNicht p.erhaltungImInteresse
  | .eintrittsrecht =>
      und (und (und p.erwerberNichtLandwirt (eintrittFlaeche p)) p.landwirtBereit)
        (nicht p.besondereUmstaende)
  | g => p.befund g

/-- Ob ein Grund zur Versagung führt: er liegt vor, und er ist nicht überwindbar oder das öffentliche Interesse überwiegt
    bei diesem Grund nicht (§ 9 Abs 2). -/
def schlaegtDurch (p : Pruefung) (g : Grund) : Wertung :=
  und (liegtVor p g) (nicht (if g.ueberwindbar then p.oeffInteresseUeberwiegt g else nein))

/-- Die Zustimmung ist zu versagen (§ 9): einer der Gründe schlägt durch. -/
def versagt (p : Pruefung) : Wertung :=
  oderListe (alleGruende.map (schlaegtDurch p))

/-- Sind die notwendigen Voraussetzungen der §§ 8 und 9 erfüllt? `ja` heißt nicht, dass die Zustimmung erteilt ist. -/
def voraussetzungenErfuellt (p : Pruefung) : Wertung :=
  und (oder p.zielNichtWidersprochen p.oeffInteresseZiele) (nicht (versagt p))

/-! ## Sätze -/

/-- **Genau dann zu versagen,** wenn ein Grund vorliegt, der nicht überwindbar ist oder bei dem das Überwiegen des
    öffentlichen Interesses verneint ist. -/
theorem versagt_gdw (p : Pruefung) :
    versagt p = ja ↔ ∃ g, liegtVor p g = ja ∧ (g.ueberwindbar = false ∨ p.oeffInteresseUeberwiegt g = nein) := by
  have h : ∀ g, schlaegtDurch p g = ja ↔
      liegtVor p g = ja ∧ (g.ueberwindbar = false ∨ p.oeffInteresseUeberwiegt g = nein) := by
    intro g
    unfold schlaegtDurch
    cases hu : g.ueberwindbar <;> cases liegtVor p g <;> cases p.oeffInteresseUeberwiegt g <;> simp [und, nicht]
  rw [versagt, oderListe_eq_ja, List.mem_map]
  exact ⟨fun ⟨g, _, hg⟩ => ⟨g, (h g).1 hg⟩, fun ⟨g, hg⟩ => ⟨g, sbg_alle_gruende_vollstaendig g, (h g).2 hg⟩⟩

/-- **Nicht überwindbar bleibt:** Ein Grund außerhalb des § 9 Abs 2 führt zur Versagung, gleichgültig, was zum
    öffentlichen Interesse festgestellt ist. -/
theorem nicht_ueberwindbar_bleibt (p : Pruefung) (g : Grund) (hu : g.ueberwindbar = false) (hv : liegtVor p g = ja) :
    versagt p = ja :=
  (versagt_gdw p).2 ⟨g, hv, Or.inl hu⟩

/-- **Eintrittsrecht bis 0,1 ha:** Stehen die übrigen Merkmale der Z 8 fest, ist der Grund genau dann offen, wenn das
    Grundstück rein landwirtschaftlich ist (zwei Lesarten der lit a). -/
theorem eintrittsrecht_offen_gdw (p : Pruefung) (hf : p.eintrittFlaecheM2 ≤ 1000) (hn : p.erwerberNichtLandwirt = ja)
    (hb : p.landwirtBereit = ja) (hu : p.besondereUmstaende = nein) :
    liegtVor p .eintrittsrecht = offen ↔ p.reinLandwirtschaftlich = true := by
  have h : ¬ p.eintrittFlaecheM2 > 1000 := by omega
  simp only [liegtVor, eintrittFlaeche, hn, hb, hu, ite_eq_right h]
  cases p.reinLandwirtschaftlich <;> decide

/-- Steht fest, dass zu versagen ist, sind die Voraussetzungen nicht erfüllt (ausgewiesen). -/
theorem versagt_schliesst_voraussetzungen_aus (p : Pruefung) (h : versagt p = ja) : voraussetzungenErfuellt p = nein := by
  unfold voraussetzungenErfuellt
  rw [h]
  cases oder p.zielNichtWidersprochen p.oeffInteresseZiele <;> rfl

/-- **Ohne Zustimmung keine volle Wirksamkeit** (ausgewiesen, entfaltet die Definition): Steht die Pflicht fest und ist die Zustimmung nicht erteilt, ist die
    Wirksamkeit gehemmt. -/
theorem gehemmt_ohne_zustimmung (g : Geschaeft) (h : zustimmungspflicht g = ja) : wirksamkeitGehemmt g false = ja := by
  simp only [wirksamkeitGehemmt, h]
  rfl

/-- Mit erteilter Zustimmung hemmt § 7 Abs 1 nie (ausgewiesen). -/
theorem erteilt_nicht_gehemmt (g : Geschaeft) : wirksamkeitGehemmt g true = nein := by
  unfold wirksamkeitGehemmt
  cases zustimmungspflicht g <;> rfl

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Eine geprüfte Lage: Ziele nicht widersprochen, kein Grund liegt vor, kein öffentliches Interesse. -/
def muster : Pruefung :=
  { zielNichtWidersprochen := ja, oeffInteresseZiele := nein, befund := fun _ => nein,
    oeffInteresseUeberwiegt := fun _ => nein, restteileReichenNicht := nein, erhaltungImInteresse := nein,
    erwerberNichtLandwirt := nein, eintrittFlaecheM2 := 6000, reinLandwirtschaftlich := false, landwirtBereit := nein, besondereUmstaende := nein }

/-- Großgrundbesitz und nachteilige Agrarstruktur; das öffentliche Interesse überwiegt nur beim Großgrundbesitz. -/
def beispielZweiGruende : Pruefung :=
  { muster with
    befund := fun g => if g = .grossgrundbesitz ∨ g = .agrarstruktur then ja else nein
    oeffInteresseUeberwiegt := fun g => if g = .grossgrundbesitz then ja else nein }

theorem beispiel_erfuellt : voraussetzungenErfuellt muster = ja := by decide

/-- Das öffentliche Interesse hilft nur dem Grund, dessen Schutzzweck es überwiegt. -/
theorem beispiel_oi_nur_ein_grund :
    schlaegtDurch beispielZweiGruende .grossgrundbesitz = nein ∧ versagt beispielZweiGruende = ja := by decide

/-- Überwiegt es auch bei der Agrarstruktur, wird nicht versagt. -/
theorem beispiel_oi_beide :
    versagt { beispielZweiGruende with oeffInteresseUeberwiegt := fun _ => ja } = nein := by decide

/-- Z 7 bleibt auch bei durchwegs überwiegendem öffentlichem Interesse (Anwendung von `nicht_ueberwindbar_bleibt`). -/
theorem beispiel_z7_bleibt :
    versagt { muster with befund := fun _ => ja, oeffInteresseUeberwiegt := fun _ => ja } = ja :=
  nicht_ueberwindbar_bleibt _ .bewirtschaftung rfl rfl

/-- Z 8 bei gemischten Grundstücken: erst über 1 000 m² (0,1 ha). -/
theorem beispiel_eintrittsrecht :
    liegtVor { muster with erwerberNichtLandwirt := ja, landwirtBereit := ja, eintrittFlaecheM2 := 1001 } .eintrittsrecht = ja ∧
    liegtVor { muster with erwerberNichtLandwirt := ja, landwirtBereit := ja, eintrittFlaecheM2 := 1000 } .eintrittsrecht = nein := by
  decide

/-- Z 8 bei rein landwirtschaftlichen Grundstücken: 1 000 m² offen (Lesarten), 1 001 m² ja. -/
theorem beispiel_eintrittsrecht_landwirtschaftlich :
    liegtVor { muster with erwerberNichtLandwirt := ja, landwirtBereit := ja, eintrittFlaecheM2 := 1000,
                           reinLandwirtschaftlich := true } .eintrittsrecht = offen ∧
    liegtVor { muster with erwerberNichtLandwirt := ja, landwirtBereit := ja, eintrittFlaecheM2 := 1001,
                           reinLandwirtschaftlich := true } .eintrittsrecht = ja :=
  ⟨(eintrittsrecht_offen_gdw _ (by decide) rfl rfl rfl).2 rfl, by decide⟩

/-- Z 2 braucht beide Merkmale. -/
theorem beispiel_restteile :
    liegtVor { muster with restteileReichenNicht := ja, erhaltungImInteresse := ja } .restteile = ja ∧
    liegtVor { muster with restteileReichenNicht := ja } .restteile = nein := by decide

/-- Eigentum an 6 000 m² zwischen Fremden, keine andere Ausnahme. -/
def beispielEigentum : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, gebaeude := false, landForstlich := true, wegeLeitungsOderSchirecht := false,
    zwischenEhegatten := false, andereAusnahme := nein }

/-- Bestandgabe über genau 5 000 m² ohne Gebäude. -/
def beispielBestandGrenzeUnten : Geschaeft := { beispielEigentum with art := .bestandgabe, flaecheM2 := 5000 }

/-- Bestandgabe über 5 001 m². -/
def beispielBestandGrenzeOben : Geschaeft := { beispielEigentum with art := .bestandgabe, flaecheM2 := 5001 }

/-- Übertragung zwischen Ehegatten. -/
def beispielEhegatten : Geschaeft := { beispielEigentum with zwischenEhegatten := true }

theorem beispiel_bestand_unten : zustimmungspflicht beispielBestandGrenzeUnten = nein := by decide

theorem beispiel_bestand_oben : zustimmungspflicht beispielBestandGrenzeOben = ja := by decide

theorem beispiel_ehegatten : zustimmungspflicht beispielEhegatten = nein := by decide

/-- Ein Leitungsrecht über 6 000 m² braucht keine Zustimmung, ein anderes Nutzungsrecht schon. -/
theorem beispiel_leitungsrecht :
    zustimmungspflicht { beispielEigentum with art := .sonstigeNutzung, wegeLeitungsOderSchirecht := true } = nein ∧
    zustimmungspflicht { beispielEigentum with art := .sonstigeNutzung } = ja := by decide

theorem beispiel_gehemmt : wirksamkeitGehemmt beispielEigentum false = ja := gehemmt_ohne_zustimmung _ (by decide)

/-- Ist offen, ob eine andere Ausnahme greift, bleibt auch die Hemmung offen. -/
theorem beispiel_ausnahme_offen : wirksamkeitGehemmt { beispielEigentum with andereAusnahme := offen } false = offen := by
  decide

/-- Ein Gebäude löst die Pflicht unabhängig von der Fläche aus. -/
theorem beispiel_gebaeude : zustimmungspflicht { beispielBestandGrenzeUnten with gebaeude := true, flaecheM2 := 100 } = ja := by
  decide

/-! ## Weitere Grenzfälle und Anwendungen -/

example : voraussetzungenErfuellt beispielZweiGruende = nein :=
  versagt_schliesst_voraussetzungen_aus _ beispiel_oi_nur_ein_grund.2
example : wirksamkeitGehemmt beispielEigentum true = nein := erteilt_nicht_gehemmt _
example : versagt { muster with befund := fun _ => offen } = offen ∧
    voraussetzungenErfuellt { muster with befund := fun _ => offen } = offen := by decide
example : voraussetzungenErfuellt { muster with zielNichtWidersprochen := nein, oeffInteresseZiele := ja } = ja := by decide
example : zustimmungspflicht { beispielEigentum with art := .fruchtnutzGebrauch } = ja := by decide
example : zustimmungspflicht { beispielBestandGrenzeUnten with art := .sonstigeNutzung } = nein ∧
    zustimmungspflicht { beispielBestandGrenzeOben with art := .sonstigeNutzung } = ja := by decide

end AustrianLawLean.SbgGVG.Genehmigung
