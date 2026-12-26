/-!
# Art der Krankenanstalt (gemeinsame Eingabe)

Keine Rechtsauskunft. Siehe README.

Die Landeskrankenanstaltengesetze regeln vieles nur für öffentliche Anstalten und übernehmen für private einzeln, was auch dort gilt
(Salzburg § 80 SKAG, Steiermark § 105 StKAG). Jede betroffene Funktion nimmt die Art als Eingabe. Wo die Verweisnorm eine Vorschrift
nicht nennt, ist das Schweigen und kein Verbot (Ergebnis `offen`).
-/

namespace AustrianLawLean.Krankenanstalten

/-- Art der Anstalt. `oeffentlich`: mit Öffentlichkeitsrecht; `privatGemeinnuetzig`: private Anstalt, die als gemeinnützig gilt
(§ 42 SKAG, § 51 StKAG); `privat`: jede andere private Anstalt. -/
inductive Anstaltsart where
  | oeffentlich
  | privatGemeinnuetzig
  | privat
  deriving DecidableEq, Repr

end AustrianLawLean.Krankenanstalten
