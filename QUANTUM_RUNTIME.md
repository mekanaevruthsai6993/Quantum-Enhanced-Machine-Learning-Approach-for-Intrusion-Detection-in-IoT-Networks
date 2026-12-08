# Quantum runtime

The tested recovery environment uses Python 3.14.3, Qiskit 2.5.1, Qiskit Machine Learning 0.9.0, NumPy 2.4.6 and scikit-learn 1.9.0. `requirements.txt` records the application environment. Older archived Colab package reports are evidence of those experiments, not the tested runtime lock.

The recovered final hybrid is a one-qubit classical/quantum pipeline. QSVC uses source-derived fidelity kernels and a fitted SVC. VQC and EstimatorQNN use the recovered fitted classifiers and actual Qiskit simulation primitives. Source-owned median imputation and ExtraTrees preprocessing are preserved. There is no PCA, no five-qubit final feature map and no claim of quantum advantage.

The source originally discarded fitted preprocessing and classifier state. `artifacts/hybrid_quantum/recover_final_chain.py` performed a necessary explicit export reproduction with unchanged fixed hyperparameters. `recovered/manifest.json` proves prediction parity to all 670 original held-out samples for every recovered head and records fresh timings separately. Do not execute that recovery as part of a realtime request.

The supplied Pure Quantum notebook is executable through the shared laboratory runner. Its original headings define the phase graph; original scientific parameters and code are preserved in a byte-identical workspace copy. IPython, pylatexenc and qiskit-algorithms are recorded in requirements.txt for local execution and display. Deployment inference remains unavailable until fitted state and a verified input contract are recovered. The historical Pure Quantum integrity manifest is currently missing, so the original baseline cannot be fully verified. Google Drive export phases require an unavailable Colab integration and display an explicit blocker locally.

Quantum jobs are asynchronous. Run `python -m workers.worker` in the same configured environment as the API. Missing or incompatible artifacts produce explicit failures. Never relabel pending jobs as successful results or convert classifier margins to confidence percentages.

No physical quantum processor was used in the validation. Local simulation is labeled as such. Hardware credentials, backend access and a verified execution record would be required before claiming quantum hardware results.
