from pathlib import Path

import clips


class ClipsEngine:
    def __init__(self):
        self.env = clips.Environment()
        self.env.load(str(Path(__file__).with_name("knowledge_base.clp")))

    def start(self):
        self.env.reset()
        self.env.run()

    def answer(self, feature, value):
        self.env.find_template("odpowiedz").assert_fact(cecha=feature, wartosc=value)
        self.env.run()

    def get_question(self):
        return self.env.eval(
            "(do-for-fact ((?p pytanie)) TRUE (create$ ?p:cecha ?p:opcje))"
        )

    def get_result(self):
        fact = next(self.env.find_template("wynik").facts(), None)
        return dict(fact) if fact is not None else None
